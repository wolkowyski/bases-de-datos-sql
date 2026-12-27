-- Unit 2, scenario 1: a teacher gives a course in a classroom.
-- Not in the tables: every classroom has at least one course (total participation).
CREATE TABLE Profesor (
    id_prof      INTEGER     PRIMARY KEY,
    nombre       VARCHAR(40) NOT NULL,
    apellido     VARCHAR(40) NOT NULL,
    especialidad VARCHAR(40) NOT NULL
);

CREATE TABLE Curso (
    id_curso INTEGER     PRIMARY KEY,
    nombre   VARCHAR(40) NOT NULL
);

CREATE TABLE Aula (
    id_aula   INTEGER PRIMARY KEY,
    capacidad INTEGER NOT NULL CHECK (capacidad > 0)
);

CREATE TABLE Dicta (
    id_prof  INTEGER NOT NULL REFERENCES Profesor (id_prof),
    id_curso INTEGER NOT NULL REFERENCES Curso (id_curso),
    id_aula  INTEGER NOT NULL REFERENCES Aula (id_aula),
    PRIMARY KEY (id_prof, id_curso, id_aula)
);
