"""Runs an exercise on the sample data and prints the result.

    py consultar.py                    list every exercise
    py consultar.py proveedores/05     statement, SQL and result
    py consultar.py vuelos             every exercise of one schema

Only needs Python: the queries run on SQLite in memory.
"""
from __future__ import annotations

import sys
from contextlib import closing
from shutil import get_terminal_size
from textwrap import fill

import motor
from algebra import SOLUTIONS


def sort_key(row: tuple) -> tuple:
    # Numbers first and in numeric order, so 10 comes after 9.
    return tuple((0, v, "") if isinstance(v, (int, float)) else (1, 0, str(v))
                 for v in row)


def count_rows(n: int) -> str:
    return f"{n} {'fila' if n == 1 else 'filas'}"


def table(columns: list[str], rows: list[tuple], ordered: bool = False) -> str:
    """The rows as text. They are sorted, unless the query already gives them in order."""
    rows = list(map(motor.normalize, rows))
    cells = [["NULL" if v is None else str(v) for v in r] for r in (rows if ordered else sorted(rows, key=sort_key))]
    widths = [max([len(c)] + [len(r[i]) for r in cells]) for i, c in enumerate(columns)]
    line = "-+-".join("-" * w for w in widths)

    def fmt(vals: list[str]) -> str:
        return " | ".join(v.ljust(w) for v, w in zip(vals, widths)).rstrip()

    out = [fmt(columns), line] + [fmt(r) for r in cells]
    out.append(f"({count_rows(len(rows))})")
    return "\n".join(" " + text for text in out)


def show(key: str) -> None:
    text, sql = motor.split_query(key)
    print(f"== {key}\n{text}\n\n{sql}\n")
    with closing(motor.sqlite_connection(key.split("/")[0])) as conn:
        columns, rows = motor.run(conn, sql)
        print(table(columns, rows, ordered="ORDER BY" in sql))
        if key in SOLUTIONS:
            rel = SOLUTIONS[key](motor.relations(conn))
            same = set(map(motor.normalize, rows)) == set(map(motor.normalize, rel.rows))
            print(f"\n Álgebra relacional: {count_rows(len(rel))}, "
                  f"{'igual que SQL' if same else 'DISTINTO de SQL'}")
    print()


def main(args: list[str]) -> int:
    for stream in (sys.stdout, sys.stderr):
        stream.reconfigure(encoding="utf-8")
    keys = motor.query_keys()
    if not args:
        # Long statements go on under their own column. Without a terminal, one line each.
        width = max(40, get_terminal_size((1000, 24)).columns - 1)
        for key in keys:
            print(fill(motor.statement(key), width, initial_indent=f"{key:16} ", subsequent_indent=" " * 17))
        return 0
    selected = [k for k in keys if k == args[0] or k.split("/")[0] == args[0]]
    if not selected:
        print(f"No existe el ejercicio {args[0]!r}. Sin argumentos, consultar.py los lista todos.", file=sys.stderr)
        return 1
    for key in selected:
        show(key)
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
