-- Unit 3, normalization: a sheet of exam grades, from first to third normal form.
-- Planilla has one value per cell, but repeats the data of a student in each exam.
CREATE TABLE Planilla (
    legajo    INTEGER     NOT NULL,
    cod_mat   INTEGER     NOT NULL,
    nombre    VARCHAR(40) NOT NULL,
    apellido  VARCHAR(40) NOT NULL,
    cod_post  INTEGER     NOT NULL,
    localidad VARCHAR(40) NOT NULL,
    materia   VARCHAR(40) NOT NULL,
    fecha     DATE        NOT NULL,
    nota      INTEGER     NOT NULL CHECK (nota BETWEEN 1 AND 10),
    PRIMARY KEY (legajo, cod_mat)
);

INSERT INTO Planilla VALUES
    (101, 1, 'Ana',   'Sosa', 3500, 'Resistencia', 'Álgebra',    '2026-07-06', 8),
    (101, 2, 'Ana',   'Sosa', 3500, 'Resistencia', 'Algoritmos', '2026-07-08', 9),
    (102, 1, 'Bruno', 'Vera', 3400, 'Corrientes',  'Álgebra',    '2026-07-06', 4),
    (102, 2, 'Bruno', 'Vera', 3400, 'Corrientes',  'Algoritmos', '2026-07-08', 7),
    (102, 3, 'Bruno', 'Vera', 3400, 'Corrientes',  'Redes',      '2026-07-10', 6),
    (103, 1, 'Carla', 'Ríos', 3500, 'Resistencia', 'Álgebra',    '2026-07-06', 10);

-- The four tables of the third normal form, filled from the sheet. If the data
-- did not follow a dependency, the primary key would reject the copy.
CREATE TABLE Localidades (
    cod_post  INTEGER     PRIMARY KEY,
    localidad VARCHAR(40) NOT NULL
);

CREATE TABLE Alumnos (
    legajo   INTEGER     PRIMARY KEY,
    nombre   VARCHAR(40) NOT NULL,
    apellido VARCHAR(40) NOT NULL,
    cod_post INTEGER     NOT NULL REFERENCES Localidades (cod_post)
);

CREATE TABLE Materias (
    cod_mat INTEGER     PRIMARY KEY,
    materia VARCHAR(40) NOT NULL
);

CREATE TABLE Notas (
    legajo  INTEGER NOT NULL REFERENCES Alumnos (legajo),
    cod_mat INTEGER NOT NULL REFERENCES Materias (cod_mat),
    fecha   DATE    NOT NULL,
    nota    INTEGER NOT NULL CHECK (nota BETWEEN 1 AND 10),
    PRIMARY KEY (legajo, cod_mat)
);

INSERT INTO Localidades SELECT DISTINCT cod_post, localidad FROM Planilla;
INSERT INTO Alumnos     SELECT DISTINCT legajo, nombre, apellido, cod_post FROM Planilla;
INSERT INTO Materias    SELECT DISTINCT cod_mat, materia FROM Planilla;
INSERT INTO Notas       SELECT legajo, cod_mat, fecha, nota FROM Planilla;
