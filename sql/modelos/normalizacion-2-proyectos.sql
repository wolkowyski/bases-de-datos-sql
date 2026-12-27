-- Unit 3, normalization: who does each task of a project, to Boyce-Codd normal form.
-- Asignacion is in third normal form, and it has two candidate keys.
CREATE TABLE Asignacion (
    proyecto VARCHAR(10) NOT NULL,
    tarea    VARCHAR(20) NOT NULL,
    empleado VARCHAR(40) NOT NULL,
    PRIMARY KEY (proyecto, tarea),
    UNIQUE (proyecto, empleado)
);

INSERT INTO Asignacion VALUES
    ('P1', 'Análisis', 'Vera'),
    ('P1', 'Diseño',   'Sosa'),
    ('P2', 'Análisis', 'Vera'),
    ('P2', 'Pruebas',  'Luna'),
    ('P3', 'Análisis', 'Ríos');

CREATE TABLE Especialidad (
    empleado VARCHAR(40) NOT NULL PRIMARY KEY,
    tarea    VARCHAR(20) NOT NULL
);

-- Out of these tables: that each task of a project is done by one employee.
CREATE TABLE Participa (
    proyecto VARCHAR(10) NOT NULL,
    empleado VARCHAR(40) NOT NULL REFERENCES Especialidad (empleado),
    PRIMARY KEY (proyecto, empleado)
);

INSERT INTO Especialidad SELECT DISTINCT empleado, tarea FROM Asignacion;
INSERT INTO Participa    SELECT proyecto, empleado FROM Asignacion;
