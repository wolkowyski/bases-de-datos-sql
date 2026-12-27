"""The solved units in docs/ show the same queries and results as the code."""
import re
from contextlib import closing

import pytest

import consultar
import motor
from algebra.unidad4 import SOLUTIONS
from test_consultas import as_bag


def exercises(name):
    """Number of the exercise -> its section."""
    text = (motor.ROOT / "docs" / name).read_text(encoding="utf-8")
    return {part.split()[0]: part for part in re.split(r"^### ", text, flags=re.MULTILINE)[1:]}


SQL = exercises("unidad-5-sql.md")
ALGEBRA = exercises("unidad-4-algebra-relacional.md")


@pytest.mark.parametrize("key", motor.query_keys())
def test_unit_5_shows_the_query_and_its_result(key):
    statement, sql = motor.split_query(key)
    number, words = statement.split(" ", 1)
    section = SQL[number]
    assert words in section
    assert "\n".join(line for line in sql.splitlines() if not line.startswith("--")) in section
    with closing(motor.sqlite_connection(key.split("/")[0])) as conn:
        assert consultar.table(*motor.run(conn, sql)) in section


@pytest.mark.parametrize("key", SOLUTIONS)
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
