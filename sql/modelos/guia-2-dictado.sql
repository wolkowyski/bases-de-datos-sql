-- Unit 2, guide, exercise 2: six ways of relating teachers and courses.
-- Dicta_por_semestre is for 2.1; Dicta, for 2.2 and 2.3; Profesor_con_curso, for 2.4
-- and 2.5; Equipo, Integra and Dicta_equipo, for 2.6.
-- Not in the tables: in 2.3 every teacher gives a course, in 2.5 every course has a
-- teacher, and in 2.6 every team has a member.
CREATE TABLE Profesor (
    dni INTEGER PRIMARY KEY
);

CREATE TABLE Curso (
    idcurso INTEGER PRIMARY KEY
);

CREATE TABLE Semestre (
    idsemestre VARCHAR(20) NOT NULL PRIMARY KEY
);

CREATE TABLE Dicta_por_semestre (
    dni        INTEGER     NOT NULL REFERENCES Profesor (dni),
    idcurso    INTEGER     NOT NULL REFERENCES Curso (idcurso),
    idsemestre VARCHAR(20) NOT NULL REFERENCES Semestre (idsemestre),
    PRIMARY KEY (dni, idcurso, idsemestre)
);

CREATE TABLE Dicta (
    dni      INTEGER     NOT NULL REFERENCES Profesor (dni),
    idcurso  INTEGER     NOT NULL REFERENCES Curso (idcurso),
    semestre VARCHAR(20) NOT NULL,
    PRIMARY KEY (dni, idcurso)
);

CREATE TABLE Profesor_con_curso (
    dni      INTEGER     PRIMARY KEY,
    idcurso  INTEGER     NOT NULL REFERENCES Curso (idcurso),
    semestre VARCHAR(20) NOT NULL
);

CREATE TABLE Equipo (
    idequipo INTEGER PRIMARY KEY
);

CREATE TABLE Integra (
    dni      INTEGER NOT NULL REFERENCES Profesor (dni),
    idequipo INTEGER NOT NULL REFERENCES Equipo (idequipo),
    PRIMARY KEY (dni, idequipo)
);

CREATE TABLE Dicta_equipo (
    idequipo INTEGER     NOT NULL REFERENCES Equipo (idequipo),
    idcurso  INTEGER     NOT NULL REFERENCES Curso (idcurso),
    semestre VARCHAR(20) NOT NULL,
    PRIMARY KEY (idequipo, idcurso)
);
