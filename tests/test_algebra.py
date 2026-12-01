"""Checks the unit 4 relational algebra against the unit 5 expected results,
on the same sample data."""
import pytest

import motor
from algebra.relacional import Relation, from_tables
from algebra.unidad4 import SOLUTIONS, ej2_d_entrega
from esperado import ESPERADO


@pytest.fixture(scope="module")
def dbs():
    return {d: from_tables(motor.sqlite_tables(motor.sqlite_connection(d)))
            for d in ("proveedores", "vuelos")}


@pytest.mark.parametrize("key", sorted(SOLUTIONS))
def test_algebra_matches_sql(dbs, key):
    result = SOLUTIONS[key](dbs[key.split("/")[0]])
    expected = {tuple(motor.normalize(v) for v in row) for row in ESPERADO[key]}
    got = {tuple(motor.normalize(v) for v in row) for row in result.rows}
    assert got == expected


def test_delivered_division_by_all_well_paid_employees_is_empty(dbs):
    # Diego earns over 100,000 but is not a pilot, so no flight is flown by
    # "every" well-paid employee: this is why 2.d had to divide by pilots.
    assert len(ej2_d_entrega(dbs["vuelos"])) == 0


# ------------------------------------------------------------ the operators
R = Relation(("a", "b"), [(1, "x"), (1, "y"), (2, "x"), (3, "y")])
S = Relation(("b",), [("x",), ("y",)])


def test_select_and_project_remove_duplicates():
    assert R.project("a").rows == {(1,), (2,), (3,)}
    assert R.select(lambda t: t.b == "x").rows == {(1, "x"), (2, "x")}


def test_division_keeps_values_paired_with_every_divisor_tuple():
    assert (R / S).rows == {(1,)}


def test_division_by_empty_relation_returns_every_candidate():
    assert (R / Relation(("b",), [])).rows == {(1,), (2,), (3,)}


def test_natural_join_matches_common_attributes():
    T = Relation(("b", "c"), [("x", 10), ("z", 20)])
    assert R.join(T).rows == {(1, "x", 10), (2, "x", 10)}


def test_set_operators():
    A = Relation(("n",), [(1,), (2,)])
    B = Relation(("m",), [(2,), (3,)])
    assert (A | B).rows == {(1,), (2,), (3,)}
    assert (A & B).rows == {(2,)}
    assert (A - B).rows == {(1,)}


def test_product_requires_renaming_repeated_attributes():
    with pytest.raises(ValueError):
        R.product(R)
    assert len(R.product(R.rename("c", "d"))) == 16


def test_union_requires_compatible_relations():
    with pytest.raises(ValueError):
        R | S
