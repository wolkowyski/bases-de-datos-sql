"""The same queries with a few more rows, chosen so that one wrong operator
changes the answer: >= instead of >, a missing DISTINCT, a JOIN instead of a
LEFT JOIN.
"""
from contextlib import closing

import pytest

import motor
from algebra.unidad4 import SOLUTIONS
from esperado import ESPERADO
from test_consultas import as_bag

SAME = "same as with the sample data"

CASES = [
    # ------------------------------------------------------------ proveedores
    ("proveedores/01", "two suppliers with the same name are one name",
     "INSERT INTO Proveedores VALUES (6, 'Big Red Tool', 'Ñandú 8'); INSERT INTO Catalog VALUES (6, 1, 9)", SAME),
    ("proveedores/08", "two parts of other colors do not make up for the red ones",
     "INSERT INTO Proveedores VALUES (6, 'Azules', 'Calle 1'); INSERT INTO Catalog VALUES (6, 5, 9), (6, 6, 9)", SAME),
    ("proveedores/11", "another supplier charges more, and another one the same",
     "INSERT INTO Catalog VALUES (3, 4, 999), (5, 7, 300)", SAME),
    ("proveedores/11", "a second Yosemite Sham sells the same part at a higher price",
     "INSERT INTO Proveedores VALUES (6, 'Yosemite Sham', 'Calle 2'); INSERT INTO Catalog VALUES (6, 2, 310)", [(2,)]),
    ("proveedores/11", "a second Yosemite Sham sells the same part at the same price",
     "INSERT INTO Proveedores VALUES (6, 'Yosemite Sham', 'Calle 2'); INSERT INTO Catalog VALUES (6, 2, 300)", SAME),
    ("proveedores/12", "a new supplier with nothing to sell leaves no part",
     "INSERT INTO Proveedores VALUES (6, 'Vacío', 'Calle 3')", []),
    # ----------------------------------------------------------------- vuelos
    ("vuelos/a", "a name that has Boeing but does not start with it",
     "INSERT INTO Avión VALUES (7, 'Simulador Boeing', 9000); INSERT INTO Certificados VALUES (3, 7)", SAME),
    ("vuelos/b", "a name that has Boeing but does not start with it",
     "INSERT INTO Avión VALUES (7, 'Simulador Boeing', 9000); INSERT INTO Certificados VALUES (3, 7)", SAME),
    ("vuelos/c", "the range is exactly the distance",
     "INSERT INTO Avión VALUES (7, 'Justo', 6000)", [(2,), (3,), (6,), (7,)]),
    ("vuelos/c", "two flights on the route, and a short one from Bonn to another city",
     """INSERT INTO Vuelos VALUES (107, 'Bonn', 'Madras', 6050, '10:00', '19:00'),
                                  (108, 'Bonn', 'París', 400, '10:00', '11:00')""", SAME),
    ("vuelos/d", "a pilot who earns exactly 100,000 does not count",
     "INSERT INTO Empleados VALUES (7, 'Gina', 100000); INSERT INTO Certificados VALUES (7, 5)", SAME),
    ("vuelos/d", "the range is exactly the distance",
     "INSERT INTO Vuelos VALUES (107, 'Salta', 'Quito', 6100, '10:00', '19:00')",
     [(101,), (103,), (104,), (106,), (107,)]),
    ("vuelos/d", "the aircraft of another pilot does not help",
     "INSERT INTO Certificados VALUES (3, 6)", SAME),
    ("vuelos/e", "a range of exactly 3,000 is not enough",
     "INSERT INTO Avión VALUES (7, 'Justo', 3000); INSERT INTO Certificados VALUES (6, 7)", SAME),
    ("vuelos/e", "a name that has Boeing but does not start with it",
     "INSERT INTO Avión VALUES (7, 'Simulador Boeing', 9000); INSERT INTO Certificados VALUES (3, 7)", SAME),
    ("vuelos/f", "everybody earns the same", "UPDATE Empleados SET salary = 1", [(1,), (2,), (3,), (4,), (5,), (6,)]),
    ("vuelos/g", "everybody earns the same, so there is no second salary", "UPDATE Empleados SET salary = 1", []),
    ("vuelos/h", "two pilots tie", "INSERT INTO Certificados VALUES (2, 1)", [(1,), (2,)]),
    ("vuelos/h", "nobody is certified", "DELETE FROM Certificados", []),
    ("vuelos/j", "without employees the sum is NULL", "DELETE FROM Certificados; DELETE FROM Empleados", [(None,)]),
    # ------------------------------------------------------------ universidad
    ("universidad/a", "a junior enrolled only with another teacher",
     """INSERT INTO Student VALUES (10, 'Íñigo Ñu', 'Civil', 'JR', 21);
        INSERT INTO Inscripto VALUES (10, 'Analisis Numerico')""", SAME),
    ("universidad/b", "exactly five students are not more than five",
     "INSERT INTO Inscripto VALUES (2, 'Algoritmos'), (8, 'Algoritmos')", SAME),
    ("universidad/b", "a class that meets both conditions appears once",
     """INSERT INTO Inscripto VALUES (1, 'Analisis Numerico'), (2, 'Analisis Numerico'), (4, 'Analisis Numerico'),
                                     (5, 'Analisis Numerico'), (6, 'Analisis Numerico')""", SAME),
    ("universidad/d", "a new room that I. Teach does not use",
     "INSERT INTO Class VALUES ('Óptica', 'TT 8', 'R1', 4)", []),
    ("universidad/e", "exactly five enrollments are not less than five",
     "INSERT INTO Inscripto VALUES (2, 'Fisica I'), (3, 'Fisica I'), (5, 'Fisica I')", [("R. Lopez",), ("S. Paz",)]),
    ("universidad/e", "a student in two classes of the same teacher counts twice",
     """INSERT INTO Class VALUES ('Algebra', 'TT 8', 'R20', 3);
        INSERT INTO Inscripto VALUES (1, 'Analisis Numerico'), (2, 'Analisis Numerico'),
                                     (1, 'Algebra'), (3, 'Algebra')""",
     [("M. Gomez",), ("S. Paz",)]),
    ("universidad/i", "nobody is enrolled", "DELETE FROM Inscripto", []),
    # ---------------------------------------------------------------- empresa
    ("empresa/b", "a budget of exactly 1,000,000 is not more than that",
     "INSERT INTO Dept VALUES (6, 'Legales', 1000000, 3)", SAME),
    ("empresa/c", "two managers tie", "INSERT INTO Dept VALUES (6, 'Legales', 300000, 2)", [("Laura",), ("Martin",)]),
    ("empresa/d", "budgets that add up to exactly 5,000,000",
     "INSERT INTO Dept VALUES (6, 'Legales', 3500000, 5)", SAME),
    ("empresa/f", "the smallest budget is exactly 1,000,000",
     "INSERT INTO Dept VALUES (6, 'Legales', 1000000, 3)", SAME),
    ("empresa/f", "the smallest budget is exactly 5,000,000",
     "INSERT INTO Dept VALUES (6, 'Legales', 5000000, 3)", SAME),
    ("empresa/f", "one department under 5,000,000 is enough",
     "INSERT INTO Dept VALUES (6, 'Legales', 2000000, 3), (7, 'Prensa', 6000000, 3)",
     [("Laura",), ("Paula",), ("Nora",)]),
    ("empresa/f", "one department under 1,000,000 rules the manager out",
     "INSERT INTO Dept VALUES (6, 'Legales', 800000, 3), (7, 'Prensa', 2000000, 3)", SAME),
]


@pytest.mark.parametrize("key, extra, rows", [pytest.param(k, e, r, id=f"{k}: {why}") for k, why, e, r in CASES])
def test_edge_case(db, key, extra, rows):
    expected = as_bag(ESPERADO[key] if rows is SAME else rows)
    assert as_bag(db.run(key.split("/")[0], motor.split_query(key)[1], extra)) == expected
    if key in SOLUTIONS:
        with closing(motor.sqlite_connection(key.split("/")[0])) as conn:
            conn.executescript(extra)
            assert set(map(motor.normalize, SOLUTIONS[key](motor.relations(conn)).rows)) == set(expected)


def test_dividing_by_an_empty_set(db):
    """With no red part, "every red part" is true for any supplier. Counting
    finds nobody, the algebra finds those who sell something and the double
    negation, everybody. docs/unidad-4-algebra-relacional.md explains it."""
    extra = "UPDATE Parts SET color = 'azul'; INSERT INTO Proveedores VALUES (6, 'Vacío', 'Calle 3')"
    counting = motor.split_query("proveedores/06")[1]
    negation = """SELECT p.sid FROM Proveedores p WHERE NOT EXISTS (
        SELECT pt.pid FROM Parts pt WHERE pt.color = 'roja'
        EXCEPT SELECT c.pid FROM Catalog c WHERE c.sid = p.sid)"""
    assert as_bag(db.run("proveedores", counting, extra)) == as_bag([])
    assert as_bag(db.run("proveedores", negation, extra)) == as_bag([(1,), (2,), (3,), (4,), (5,), (6,)])
    with closing(motor.sqlite_connection("proveedores")) as conn:
        conn.executescript(extra)
        assert SOLUTIONS["proveedores/06"](motor.relations(conn)).rows == {(1,), (2,), (3,), (4,), (5,)}
