-- Unit 2, scenario 6: teachers, courses and faculties.
-- Not in the tables: every course has at least one teacher and one faculty.
CREATE TABLE Profesor (
    id_profesor  INTEGER     PRIMARY KEY,
    nombre       VARCHAR(40) NOT NULL,
    apellido     VARCHAR(40) NOT NULL,
    especialidad VARCHAR(40) NOT NULL
);

CREATE TABLE Facultad (
    direccion VARCHAR(80) NOT NULL PRIMARY KEY,
    nombre    VARCHAR(80) NOT NULL
);

CREATE TABLE Curso (
    id_curso  INTEGER     PRIMARY KEY,
    nombre    VARCHAR(40) NOT NULL,
    cupos     INTEGER     NOT NULL CHECK (cupos > 0),
    tot_horas INTEGER     NOT NULL CHECK (tot_horas > 0)
);

CREATE TABLE Grado (
    id_curso INTEGER     PRIMARY KEY REFERENCES Curso (id_curso),
    titulo   VARCHAR(40) NOT NULL
);

CREATE TABLE Posgrado (
    id_curso INTEGER     PRIMARY KEY REFERENCES Curso (id_curso),
    tipo     VARCHAR(40) NOT NULL
);

CREATE TABLE Dicta (
    id_profesor INTEGER NOT NULL REFERENCES Profesor (id_profesor),
    id_curso    INTEGER NOT NULL REFERENCES Curso (id_curso),
    PRIMARY KEY (id_profesor, id_curso)
);

CREATE TABLE Pertenece (
    id_curso  INTEGER     NOT NULL REFERENCES Curso (id_curso),
    direccion VARCHAR(80) NOT NULL REFERENCES Facultad (direccion),
    PRIMARY KEY (id_curso, direccion)
);
