"""The solved units in docs/ show the same queries and results as the code."""
import re
import sqlite3
from contextlib import closing

import pytest

import consultar
import motor
from algebra import SOLUTIONS
from notacion import model, notation
from test_consultas import as_bag, query


def exercises(name):
    """Number of the exercise -> its section."""
    text = (motor.ROOT / "docs" / name).read_text(encoding="utf-8")
    return {part.split()[0]: part for part in re.split(r"^### ", text, flags=re.MULTILINE)[1:]}


SQL = exercises("unidad-5-sql.md") | exercises("practica.md")
ALGEBRA = exercises("unidad-4-algebra-relacional.md")
NORMALIZATION = [name for name in motor.models() if name.startswith("normalizacion")]


@pytest.mark.parametrize("key", motor.query_keys())
def test_page_shows_the_query_and_its_result(key):
    statement, sql = motor.split_query(key)
    number, words = statement.split(" ", 1)
    section = SQL[number]
    assert words in section
    assert "\n".join(line for line in sql.splitlines() if not line.startswith("--")) in section
    with closing(motor.sqlite_connection(key.split("/")[0])) as conn:
        assert consultar.table(*motor.run(conn, query(key)), ordered="ORDER BY" in sql) in section


@pytest.mark.parametrize("name", [name for name in motor.models() if name not in NORMALIZATION])
def test_page_shows_the_tables_of_the_scenario(name):
    page = {"carpeta": "unidad-2-modelo-entidad-relacion", "guia": "unidad-2-guia", "extra": "unidad-2-mas-escenarios",
            "unidad": "unidad-3-modelo-relacional"}[name.split("-")[0]]
    text = (motor.ROOT / "docs" / f"{page}.md").read_text(encoding="utf-8")
    assert model(name) in text
    assert f"(../sql/modelos/{name}.sql)" in text


@pytest.mark.parametrize("name", NORMALIZATION)
def test_normalization_shows_its_tables_and_joins_them_back(db, name):
    text = (motor.ROOT / "docs" / "unidad-3-normalizacion.md").read_text(encoding="utf-8")
    section, = (part for part in text.split("\n## ") if f"(../sql/modelos/{name}.sql)" in part)
    tables = {line.split("**")[1]: line for line in notation(motor.model_script(name))}
    with closing(sqlite3.connect(":memory:")) as conn:
        conn.executescript(motor.model_script(name))
        for table, line in tables.items():
            assert line in section
            assert f"`{table}`\n\n```text\n" + consultar.table(*motor.run(conn, f"SELECT * FROM {table}")) in section
    join = re.search(r"```sql\n(.*?)```", section, flags=re.DOTALL)[1]
    assert as_bag(db.model(name, "", join)) == as_bag(db.model(name, "", f"SELECT * FROM {next(iter(tables))}"))


@pytest.mark.parametrize("domain", motor.DOMAINS)
def test_page_shows_the_tables_of_the_schema(domain):
    page = "practica" if domain in ("musica", "futbol", "facturacion", "rrhh") else "unidad-5-sql"
    tables = "\n".join(notation(motor.setup_script(domain)))
    assert tables in (motor.ROOT / "docs" / f"{page}.md").read_text(encoding="utf-8")


@pytest.mark.parametrize("key", [key for key in SOLUTIONS if key.split("/")[0] in ("proveedores", "vuelos")])
def test_unit_4_shows_the_result_of_the_algebra(key):
    domain, name = key.split("/")
    section = ALGEBRA[f"3.{int(name)}" if domain == "proveedores" else f"5.{ord(name) - ord('a') + 1}"]
    with closing(motor.sqlite_connection(domain)) as conn:
        result = SOLUTIONS[key](motor.relations(conn))
    assert consultar.table(list(result.attributes), list(result.rows)) in section


def test_recursive_query_of_5_11(db):
    sql = re.search(r"```sql\n(.*?)```", ALGEBRA["5.11"], flags=re.DOTALL)[1]
    assert as_bag(db.run("vuelos", sql)) == as_bag([("Resistencia",), ("Buenos Aires",), ("Madrid",)])
    # A round trip does not leave it looping.
    assert as_bag(db.run("vuelos", sql.replace("Corrientes", "Bonn"))) == as_bag([("Madras",), ("Bonn",)])
