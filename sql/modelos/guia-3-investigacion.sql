-- Unit 2, guide, exercise 3: research projects of a university.
-- The supervisor is a column of Asiste: there is one for each pair of student and
-- project.
-- Not in the tables: every project has a researcher and an assistant, every teacher
-- has a department, and an adviser is older than the student.
CREATE TABLE Profesor (
    dni          INTEGER     PRIMARY KEY,
    nombre       VARCHAR(40) NOT NULL,
    edad         INTEGER     NOT NULL,
    jerarquia    VARCHAR(40) NOT NULL,
    especialidad VARCHAR(40) NOT NULL
);

CREATE TABLE Departamento (
    nro_depto    INTEGER     PRIMARY KEY,
    nombre       VARCHAR(40) NOT NULL,
    oficina      VARCHAR(40) NOT NULL,
    dni_director INTEGER     NOT NULL REFERENCES Profesor (dni)
);

CREATE TABLE Trabaja (
    dni        INTEGER NOT NULL REFERENCES Profesor (dni),
    nro_depto  INTEGER NOT NULL REFERENCES Departamento (nro_depto),
    porcentaje INTEGER NOT NULL CHECK (porcentaje BETWEEN 1 AND 100),
    PRIMARY KEY (dni, nro_depto)
);

CREATE TABLE Proyecto (
    nro_proyecto    INTEGER       PRIMARY KEY,
    sponsor         VARCHAR(40)   NOT NULL,
    inicio          DATE          NOT NULL,
    fin             DATE,
    presupuesto     NUMERIC(14,2) NOT NULL,
    dni_responsable INTEGER       NOT NULL REFERENCES Profesor (dni),
    CHECK (fin >= inicio)
);

CREATE TABLE Investiga (
    dni          INTEGER NOT NULL REFERENCES Profesor (dni),
    nro_proyecto INTEGER NOT NULL REFERENCES Proyecto (nro_proyecto),
    PRIMARY KEY (dni, nro_proyecto)
);

CREATE TABLE Estudiante (
    dni        INTEGER     PRIMARY KEY,
    nombre     VARCHAR(40) NOT NULL,
    edad       INTEGER     NOT NULL,
    titulo     VARCHAR(40) NOT NULL,
    nro_depto  INTEGER     NOT NULL REFERENCES Departamento (nro_depto),
    dni_asesor INTEGER     REFERENCES Estudiante (dni),
    CHECK (dni_asesor <> dni)
);

CREATE TABLE Asiste (
    dni_estudiante INTEGER NOT NULL REFERENCES Estudiante (dni),
    nro_proyecto   INTEGER NOT NULL REFERENCES Proyecto (nro_proyecto),
    dni_supervisor INTEGER NOT NULL REFERENCES Profesor (dni),
    PRIMARY KEY (dni_estudiante, nro_proyecto)
);
