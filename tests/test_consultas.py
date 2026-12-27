"""Runs every query of sql/*/consultas and compares it with tests/esperado.py."""
from collections import Counter

import pytest

import motor
from esperado import ESPERADO, TODAY


def as_bag(rows):
    return Counter(map(motor.normalize, rows))


def query(key):
    """The SQL of an exercise, with a fixed day where it asks for today's."""
    return motor.split_query(key)[1].replace("CURRENT_DATE", f"'{TODAY}'")


def test_every_exercise_has_an_expected_result():
    assert set(motor.query_keys()) == set(ESPERADO)


@pytest.mark.parametrize("key", motor.query_keys())
def test_query(db, key):
    rows = db.run(key.split("/")[0], query(key))
    assert as_bag(rows) == as_bag(ESPERADO[key])
    if "ORDER BY" in query(key):
        assert list(map(motor.normalize, rows)) == ESPERADO[key]


def test_age_uses_the_day_of_the_engine(db):
    assert len(db.run("rrhh", motor.split_query("rrhh/d")[1])) == 3


@pytest.mark.parametrize("key", motor.query_keys())
def test_query_states_its_exercise(key):
    assert motor.statement(key), f"{key} has no exercise text in its header"
