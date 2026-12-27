"""Checks the unit 4 relational algebra against the unit 5 expected results,
on the same sample data."""
from contextlib import closing

import pytest

import motor
from algebra import unidad4
from algebra.relacional import Relation
from algebra.unidad4 import SOLUTIONS
from esperado import ESPERADO


@pytest.fixture(scope="module")
def dbs():
    result = {}
    for domain in ("proveedores", "vuelos"):
        with closing(motor.sqlite_connection(domain)) as conn:
            result[domain] = motor.relations(conn)
    return result


@pytest.mark.parametrize("key", sorted(SOLUTIONS))
def test_algebra_matches_sql(dbs, key):
    result = SOLUTIONS[key](dbs[key.split("/")[0]])
    assert set(map(motor.normalize, result.rows)) == set(map(motor.normalize, ESPERADO[key]))


# ------------------------------------- two steps that change the whole answer
def test_intersection_of_whole_rows_is_empty(dbs):
    # A red row never equals a green one: 1.4 has to project before it intersects.
    db = dbs["proveedores"]
    red, green = (db["Catalog"].join(db["Parts"].select(lambda t, c=c: t.color == c)) for c in ("roja", "verde"))
    assert len((red & green).project("sid")) == 0


def test_division_by_all_well_paid_employees_is_empty(dbs):
    # Diego earns over 100,000 but is not a pilot, so no flight is flown by
    # "every" well-paid employee: 2.d has to divide by the pilots.
    db = dbs["vuelos"]
    well_paid = db["Empleados"].select(lambda t: t.salary > 100000).project("eid")
    can_fly = db["Vuelos"].theta_join(db["Avión"], lambda t: t.distance <= t.cruisingrange).join(db["Certificados"])
    assert len(can_fly.project("flno", "eid") / well_paid) == 0


# --------------------------------------------- exercise 4: reading expressions
def test_exercise_4():
    # Two suppliers share a name: one sells a red part under 100, and the other
    # one a green part. Perfunctory Parts sells both.
    with closing(motor.sqlite_connection("proveedores")) as conn:
        conn.executescript("""INSERT INTO Proveedores VALUES (6, 'Gemelos', 'Calle 1'), (7, 'Gemelos', 'Calle 2');
            INSERT INTO Catalog VALUES (6, 1, 50), (7, 3, 50), (4, 2, 99)""")
        db = motor.relations(conn)
    assert unidad4.ej4_a(db).rows == {("Gemelos",), ("Perfunctory Parts",)}
    with pytest.raises(ValueError, match="cannot project"):
        unidad4.ej4_b(db)
    assert unidad4.ej4_c(db).rows == {("Gemelos",), ("Perfunctory Parts",)}
    assert unidad4.ej4_d(db).rows == {(4,)}
    assert unidad4.ej4_e(db).rows == {("Perfunctory Parts",)}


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
