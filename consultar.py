"""Runs an exercise on the sample data and prints the result.

    py consultar.py                    list every exercise
    py consultar.py proveedores/05     statement, SQL and result
    py consultar.py vuelos             every exercise of one schema

Only needs Python: the queries run on SQLite in memory.
"""
from __future__ import annotations

import sys

import motor
from algebra.relacional import from_tables
from algebra.unidad4 import SOLUTIONS


def sort_key(row: tuple) -> tuple:
    # Numbers first and in numeric order, so 10 comes after 9.
    return tuple((0, v, "") if isinstance(v, (int, float)) else (1, 0, str(v))
                 for v in map(motor.normalize, row))


def count_rows(n: int) -> str:
    return f"{n} {'fila' if n == 1 else 'filas'}"


def table(columns: list[str], rows: list[tuple]) -> str:
    cells = [[str(motor.normalize(v)) for v in r] for r in sorted(rows, key=sort_key)]
    widths = [max([len(c)] + [len(r[i]) for r in cells]) for i, c in enumerate(columns)]
    line = "-+-".join("-" * w for w in widths)

    def fmt(vals: list[str]) -> str:
        return " | ".join(v.ljust(w) for v, w in zip(vals, widths)).rstrip()

    out = [fmt(columns), line] + [fmt(r) for r in cells]
    out.append(f"({count_rows(len(rows))})")
    return "\n".join(" " + text for text in out)


def show(key: str) -> None:
    domain = key.split("/")[0]
    text, sql = motor.split_query(key)
    print(f"== {key}\n{text}\n\n{sql}\n")
    columns, rows = motor.run(motor.sqlite_connection(domain), sql)
    print(table(columns, rows))
    if key in SOLUTIONS:
        db = from_tables(motor.sqlite_tables(motor.sqlite_connection(domain)))
        rel = SOLUTIONS[key](db)
        same = {tuple(map(motor.normalize, r)) for r in rows} == \
               {tuple(map(motor.normalize, r)) for r in rel.rows}
        print(f"\n Álgebra relacional (unidad 4): {count_rows(len(rel))}, "
              f"{'igual que SQL' if same else 'DISTINTO de SQL'}")
    print()


def main(args: list[str]) -> int:
    for stream in (sys.stdout, sys.stderr):
        stream.reconfigure(encoding="utf-8")
    keys = motor.query_keys()
    if not args:
        for key in keys:
            print(f"{key:16} {motor.statement(key)[:90]}")
        return 0
    selected = [k for k in keys if k == args[0] or k.split("/")[0] == args[0]]
    if not selected:
        print(f"No existe el ejercicio {args[0]!r}. Usá: py consultar.py", file=sys.stderr)
        return 1
    for key in selected:
        show(key)
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
