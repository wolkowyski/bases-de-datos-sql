"""Loads the schemas and runs the queries on SQLite (bundled with Python).

The same files also run on PostgreSQL: see tests/conftest.py.
"""
from __future__ import annotations

import sqlite3
from collections.abc import Iterable
from decimal import Decimal
from pathlib import Path

from algebra.relacional import Relation

ROOT = Path(__file__).resolve().parent
SQL_DIR = ROOT / "sql"
DOMAINS = ("proveedores", "vuelos", "universidad", "empresa",
           "musica", "futbol", "facturacion", "rrhh")


def setup_script(domain: str) -> str:
    """Schema followed by the sample data of one domain."""
    folder = SQL_DIR / domain
    return "\n".join((folder / f).read_text(encoding="utf-8")
                     for f in ("esquema.sql", "datos.sql"))


def models() -> list[str]:
    """The files of sql/modelos: the tables of each scenario of units 2 and 3."""
    return [p.stem for p in sorted((SQL_DIR / "modelos").glob("*.sql"))]


def model_script(name: str) -> str:
    return (SQL_DIR / "modelos" / f"{name}.sql").read_text(encoding="utf-8")


def query_keys() -> list[str]:
    """Every exercise as 'domain/name', in the order of the guide."""
    return [f"{d}/{p.stem}" for d in DOMAINS
            for p in sorted((SQL_DIR / d / "consultas").glob("*.sql"))]


def query_path(key: str) -> Path:
    domain, name = key.split("/")
    return SQL_DIR / domain / "consultas" / f"{name}.sql"


def split_query(key: str) -> tuple[str, str]:
    """(exercise text, query). The text is the first comment paragraph of the
    file; the query is everything after the blank line that ends the header."""
    header, _, body = query_path(key).read_text(encoding="utf-8").partition("\n\n")
    text = []
    for line in header.splitlines():
        if line.strip() == "--":
            break
        text.append(line.removeprefix("--").strip())
    return " ".join(text), body.strip()


def statement(key: str) -> str:
    return split_query(key)[0]


def sqlite_connection(domain: str) -> sqlite3.Connection:
    conn = sqlite3.connect(":memory:")
    conn.execute("PRAGMA foreign_keys = ON")
    conn.executescript(setup_script(domain))
    return conn


def run(conn, sql: str) -> tuple[list[str], list[tuple]]:
    cur = conn.cursor()
    cur.execute(sql)
    columns = [d[0] for d in cur.description]
    return columns, [tuple(r) for r in cur.fetchall()]


def relations(conn: sqlite3.Connection) -> dict[str, Relation]:
    """Every table as a relation, for the relational algebra."""
    names = conn.execute("SELECT name FROM sqlite_master WHERE type = 'table'").fetchall()
    return {name: Relation(*run(conn, f'SELECT * FROM "{name}"')) for name, in names}


def normalize(row: Iterable) -> tuple:
    """Makes rows comparable across engines: PostgreSQL returns Decimal for
    NUMERIC and AVG, SQLite returns int or float."""
    def plain(value):
        if isinstance(value, (Decimal, float)):
            value = round(float(value), 2)
            return int(value) if value.is_integer() else value
        return value

    return tuple(map(plain, row))
