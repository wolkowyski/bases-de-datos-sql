"""Writes the tables of a database in the notation of the course, reading them from
the database itself: Pago(id_venta, nro_pago, fecha) with its key and its foreign keys."""
import sqlite3
from contextlib import closing

import motor


def notation(script: str) -> list[str]:
    with closing(sqlite3.connect(":memory:")) as conn:
        conn.executescript(script)
        out = []
        for name, in conn.execute("SELECT name FROM sqlite_master WHERE type = 'table'"):
            columns = conn.execute(f'PRAGMA table_info("{name}")').fetchall()
            key = [c[1] for c in sorted((c for c in columns if c[5]), key=lambda c: c[5])]
            rest = [c[1] for c in columns if not c[5]]
            foreign = {}
            for number, _, table, column, *_ in conn.execute(f'PRAGMA foreign_key_list("{name}")'):
                foreign.setdefault(number, (table, []))[1].append(column)
            order = [c[1] for c in columns]
            links = []
            for table, cols in sorted(foreign.values(), key=lambda f: [order.index(c) for c in f[1]]):
                links.append(f"{cols[0] if len(cols) == 1 else '(' + ', '.join(cols) + ')'} → {table}")
            line = f"**{name}**({', '.join(['<ins>' + ', '.join(key) + '</ins>'] + rest)})"
            out.append("- " + line + (" · " + ", ".join(links) if links else ""))
        return out


def model(name: str) -> str:
    return "\n".join(notation(motor.model_script(name)))
