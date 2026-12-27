"""The tables of sql/modelos: they are created on every engine, and their
constraints reject what the scenario does not allow."""
import pytest

import motor


@pytest.mark.parametrize("name", motor.models())
def test_tables_are_created(db, name):
    db.model(name, "", "SELECT 1")


SALE = """INSERT INTO Cliente VALUES (1, 'Ana', 'Sosa', '555');
    INSERT INTO Venta VALUES (10, '2026-05-02', 900, 1), (11, '2026-05-03', 500, 1);
    INSERT INTO Pago VALUES (10, 1, '2026-05-02', 400), (10, 2, '2026-06-02', 500), (11, 1, '2026-05-03', 500);"""
USERS = "INSERT INTO Usuario VALUES (1, 'Ana', 'Sosa', '555', 'ana@example.com');"
RESEARCH = """INSERT INTO Profesor VALUES (1, 'Ana', 50, 'Titular', 'Redes'), (2, 'Luis', 40, 'Adjunto', 'Datos');
    INSERT INTO Departamento VALUES (7, 'Sistemas', 'A1', 1);
    INSERT INTO Proyecto VALUES (3, 'CONICET', '2026-01-01', NULL, 1000, 1);
    INSERT INTO Estudiante VALUES (20, 'Eva', 24, 'Doctorado', 7, NULL); INSERT INTO Asiste VALUES (20, 3, 1);"""
FAMILY = """INSERT INTO Empleado VALUES (1, 1000, '555'), (2, 1000, '556');
    INSERT INTO Hijo VALUES (1, 'Ema', 5), (2, 'Ema', 7);"""
AIRPORT = """INSERT INTO Modelo VALUES ('DC-10', 250, 120), ('B737', 180, 60);
    INSERT INTO Avion VALUES ('LV-1', 'DC-10'), ('LV-2', 'B737');
    INSERT INTO Empleado VALUES (1, 100); INSERT INTO Tecnico VALUES (1, 'Ana', 'Calle 1', '555', 1000);
    INSERT INTO Experto VALUES (1, 'DC-10'); INSERT INTO Prueba VALUES (50, 'Motor', 10);"""
PHARMACY = """INSERT INTO Farmaceutica VALUES ('Norte', '555'), ('Sur', '556');
    INSERT INTO Droga VALUES ('Norte', 'Alivio', 'A'), ('Sur', 'Alivio', 'B');
    INSERT INTO Farmacia VALUES ('Centro', 'Calle 1', '557');
    INSERT INTO Vende VALUES ('Centro', 'Norte', 'Alivio', 10), ('Centro', 'Sur', 'Alivio', 12);"""
SHOP = """INSERT INTO Asignatura VALUES (1, 'Bases de Datos');
    INSERT INTO Apunte VALUES (1, 'SQL', '2026-03-01', 500);
    INSERT INTO Persona VALUES ('a@example.com', 'Ana'), ('b@example.com', 'Beto');
    INSERT INTO Cliente VALUES ('a@example.com', 'Calle 1', '1', '555'), ('b@example.com', 'Calle 2', '2', '556');
    INSERT INTO Tarjeta VALUES ('Visa', '1111', '2030-01-01', 'a@example.com');"""
BUILDINGS = """INSERT INTO Administrador VALUES (1, 'Ana', 77); INSERT INTO Banco VALUES (5, 'Banco', 'Luis');
    INSERT INTO Cuenta VALUES (5, 1, 1, 1, 0), (5, 1, 1, 2, 0);
    INSERT INTO Propietario VALUES (9, 'Eva', 'Paz', 'Calle 3', '555');
    INSERT INTO Consorcio VALUES (100, 'Torre', 'Calle 3', '3500', 'Resistencia', 1, 900, 9, 5, 1, 1, 1);
    INSERT INTO Sector VALUES ('Luz');
    INSERT INTO Empresa VALUES ('30-1', 'Luz SA', 'Calle 4', '556', 'Leo', 'Luz'),
        ('30-2', 'Rayo SA', 'Calle 5', '557', 'Mia', 'Luz');
    INSERT INTO Contrata VALUES (100, '30-1');"""
NGO = """INSERT INTO Asociacion VALUES ('30-1', 'Monte', 'Calle 1', 'Chaco', 'ecologista', 'si'),
        ('30-2', 'Puente', 'Calle 2', 'Chaco', 'integración', 'no');
    INSERT INTO Trabajador VALUES (1, 'Ana', '2026-01-01', '30-1', 'Argentina');
    INSERT INTO Proyecto VALUES ('30-1', 1, 'Argentina', 'Chaco', 'Plantar', 10, NULL),
        ('30-1', 2, 'Perú', 'Cusco', 'Regar', 20, NULL),
        ('30-2', 1, 'Argentina', 'Formosa', 'Enseñar', 30, NULL);"""

REJECTED = [
    ("carpeta-02-empresa", "nobody supervises himself",
     "INSERT INTO Empleado VALUES (1, 10, 'Ana', 'Sosa', '555', NULL);",
     "UPDATE Empleado SET id_supervisor = 1"),
    ("carpeta-03-ventas", "an order without a customer", "",
     "INSERT INTO Pedido VALUES (1, '2026-05-02', 100, NULL)"),
    ("carpeta-04-concesionaria", "two payments with the same number in a sale",
     SALE, "INSERT INTO Pago VALUES (10, 1, '2026-07-02', 1)"),
    ("carpeta-05-hospital", "a doctor who is not part of the staff", "", "INSERT INTO Doctor VALUES (1, 'Clínica')"),
    ("carpeta-07-evaluaciones", "an exam without a student", "INSERT INTO Curso VALUES (1, 'Redes', 30, 90);",
     "INSERT INTO Evaluacion VALUES (1, 8, 8, NULL, 1)"),
    ("carpeta-10-streaming", "a subscription in an unknown state",
     USERS + "INSERT INTO Plan VALUES (1, 'Básico', 100, 1);",
     "INSERT INTO Se_suscribe VALUES (1, 1, 'pausado')"),
    ("guia-2-dictado", "2.4: a teacher with two courses",
     "INSERT INTO Curso VALUES (1), (2); INSERT INTO Profesor_con_curso VALUES (9, 1, '2026-1');",
     "INSERT INTO Profesor_con_curso VALUES (9, 2, '2026-1')"),
    ("guia-3-investigacion", "a second supervisor for the same student and project",
     RESEARCH, "INSERT INTO Asiste VALUES (20, 3, 2)"),
    ("guia-4-empresa", "two children with the same name and the same parent",
     FAMILY, "INSERT INTO Hijo VALUES (1, 'Ema', 3)"),
    ("guia-5-discografica", "an address with two phones", "INSERT INTO Domicilio VALUES ('Calle 1', '555');",
     "INSERT INTO Domicilio VALUES ('Calle 1', '556')"),
    ("guia-6-aeropuerto", "6.2: a technician who is not an expert in that model", AIRPORT,
     "INSERT INTO Control VALUES (1, '2026-05-02', 3, 9, 50, 'LV-2', 'B737', 1)"),
    ("guia-6-aeropuerto", "6.2: the model is not the one of the aircraft", AIRPORT,
     "INSERT INTO Control VALUES (1, '2026-05-02', 3, 9, 50, 'LV-2', 'DC-10', 1)"),
    ("guia-7-farmacias", "a contract that ends before it starts", PHARMACY,
     "INSERT INTO Contrata VALUES ('Centro', 'Norte', '2026-05-02', '2026-05-01', 'Texto', 'Eva')"),
    ("extra-libreria", "paying with the card of someone else", SHOP,
     "INSERT INTO Compra VALUES ('u/1', '2026-05-02', '2026-05-09', 'b@example.com', 1, 'SQL', 'Visa', '1111')"),
    ("extra-consorcios", "a bill of a company that the building did not hire", BUILDINGS,
     "INSERT INTO Gasto VALUES ('30-2', 1, '2026-05-02', 100, 100)"),
    ("extra-ongs", "a worker with projects in two countries",
     NGO + "INSERT INTO Asignado VALUES (1, '30-1', 1, 'Argentina');",
     "INSERT INTO Asignado VALUES (1, '30-1', 2, 'Perú')"),
    ("extra-ongs", "a project of another association",
     NGO, "INSERT INTO Asignado VALUES (1, '30-2', 1, 'Argentina')"),
    ("unidad-3-empleados", "an employee who manages two departments",
     """INSERT INTO Empleados VALUES (1, 'Ana Sosa', 1000, '555');
        INSERT INTO Departamentos VALUES (1, 'Ventas', 100, 1, NULL);""",
     "INSERT INTO Departamentos VALUES (2, 'Compras', 100, 1, NULL)"),
    ("unidad-3-cursos", "a room with two courses at the same time",
     """INSERT INTO Courses VALUES ('A', 'Redes', 5), ('B', 'Datos', 5);
        INSERT INTO Rooms VALUES (1, 'Calle 1', 30); INSERT INTO Meets_In VALUES ('A', 1, 'Lun 8');""",
     "INSERT INTO Meets_In VALUES ('B', 1, 'Lun 8')"),
    ("normalizacion-1-notas", "a postal code with two towns", "", "INSERT INTO Localidades VALUES (3500, 'Fontana')"),
    ("normalizacion-2-proyectos", "third form: two employees with the same task in a project", "",
     "INSERT INTO Asignacion VALUES ('P1', 'Análisis', 'Ríos')"),
    ("normalizacion-2-proyectos", "Boyce-Codd: an employee with two specialties", "",
     "INSERT INTO Especialidad VALUES ('Vera', 'Diseño')"),
]


@pytest.mark.parametrize("name, script, wrong", [pytest.param(n, s, w, id=f"{n}: {why}") for n, why, s, w in REJECTED])
def test_constraint_rejects(db, name, script, wrong):
    if script:
        db.model(name, script, "SELECT 1")  # what comes before is right
    with pytest.raises(db.IntegrityError):
        db.model(name, script, wrong)


ACCEPTED = [
    ("carpeta-04-concesionaria", "a sale takes its payments with it", SALE + "DELETE FROM Venta WHERE id_venta = 10;",
     "SELECT id_venta, nro_pago FROM Pago", [(11, 1)]),
    ("guia-4-empresa", "an employee takes the children with them", FAMILY + "DELETE FROM Empleado WHERE dni = 1;",
     "SELECT dni_empleado, nombre FROM Hijo", [(2, "Ema")]),
    ("guia-6-aeropuerto", "an expert tests an aircraft of that model",
     AIRPORT + "INSERT INTO Control VALUES (1, '2026-05-02', 3, 9, 50, 'LV-1', 'DC-10', 1);",
     "SELECT COUNT(*) FROM Control", [(1,)]),
    ("guia-7-farmacias", "a company takes its drugs, also out of the pharmacies",
     PHARMACY + "DELETE FROM Farmaceutica WHERE nombre = 'Norte';",
     "SELECT farmaceutica FROM Vende", [("Sur",)]),
    ("extra-libreria", "the same customer buys the same notes twice",
     SHOP + """INSERT INTO Compra VALUES
        ('u/1', '2026-05-02', '2026-05-09', 'a@example.com', 1, 'SQL', 'Visa', '1111'),
        ('u/2', '2026-06-02', '2026-06-09', 'a@example.com', 1, 'SQL', 'Visa', '1111');""",
     "SELECT COUNT(*) FROM Compra", [(2,)]),
    ("unidad-3-empleados", "a new dni reaches the children and their sports",
     """INSERT INTO Empleados VALUES (1, 'Ana Sosa', 1000, '555'); INSERT INTO Hijos VALUES (1, 'Ema', 5);
        INSERT INTO Disciplinas VALUES ('Tenis', 50); INSERT INTO Practican VALUES (1, 'Ema', 'Tenis');
        UPDATE Empleados SET dni = 2;""",
     "SELECT padre FROM Practican", [(2,)]),
    ("normalizacion-2-proyectos", "Boyce-Codd does not control who else has that task",
     "INSERT INTO Participa VALUES ('P1', 'Ríos');",
     "SELECT COUNT(*) FROM Participa NATURAL JOIN Especialidad WHERE proyecto = 'P1' AND tarea = 'Análisis'", [(2,)]),
]


@pytest.mark.parametrize("name, script, sql, rows",
                         [pytest.param(n, s, q, r, id=f"{n}: {why}") for n, why, s, q, r in ACCEPTED])
def test_constraint_accepts(db, name, script, sql, rows):
    assert db.model(name, script, sql) == rows


@pytest.mark.parametrize("two, extra", [("Trabaja_con NATURAL JOIN Trata", ("Sosa", "Sur", "rodilla")),
                                        ("Trabaja_con NATURAL JOIN Cubre", ("Paz", "Norte", "columna")),
                                        ("Trata NATURAL JOIN Cubre", ("Ríos", "Norte", "columna"))])
def test_fifth_normal_form_needs_the_three_tables(db, two, extra):
    sql = f"SELECT profesional, obra_social, lesion FROM {two} EXCEPT SELECT * FROM Atiende"
    assert db.model("normalizacion-4-consultorios", "", sql) == [extra]
