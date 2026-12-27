-- Unit 2, guide, exercise 6: aircraft of an airport, their tests and who does them.
-- Control repeats the model of the aircraft on purpose: with it, the two composite
-- keys check that the technician is an expert in that model (question 6.2).
-- Not in the tables: every technician is an expert in some model, nobody is a
-- technician and a controller at once, and a score is not over its maximum.
CREATE TABLE Modelo (
    nro_modelo VARCHAR(20) NOT NULL PRIMARY KEY,
    capacidad  INTEGER     NOT NULL,
    peso       INTEGER     NOT NULL
);

CREATE TABLE Avion (
    nro_registro VARCHAR(20) NOT NULL PRIMARY KEY,
    nro_modelo   VARCHAR(20) NOT NULL REFERENCES Modelo (nro_modelo),
    UNIQUE (nro_registro, nro_modelo)
);

CREATE TABLE Empleado (
    dni            INTEGER PRIMARY KEY,
    nro_afiliacion INTEGER NOT NULL UNIQUE
);

CREATE TABLE Tecnico (
    dni       INTEGER       PRIMARY KEY REFERENCES Empleado (dni),
    nombre    VARCHAR(40)   NOT NULL,
    direccion VARCHAR(80)   NOT NULL,
    telefono  VARCHAR(20)   NOT NULL,
    salario   NUMERIC(12,2) NOT NULL
);

CREATE TABLE Controlador (
    dni          INTEGER PRIMARY KEY REFERENCES Empleado (dni),
    fecha_examen DATE    NOT NULL
);

CREATE TABLE Experto (
    dni        INTEGER     NOT NULL REFERENCES Tecnico (dni),
    nro_modelo VARCHAR(20) NOT NULL REFERENCES Modelo (nro_modelo),
    PRIMARY KEY (dni, nro_modelo)
);

CREATE TABLE Prueba (
    nro_afa     INTEGER     PRIMARY KEY,
    nombre      VARCHAR(40) NOT NULL,
    puntaje_max INTEGER     NOT NULL CHECK (puntaje_max > 0)
);

CREATE TABLE Control (
    id_control   INTEGER      PRIMARY KEY,
    fecha        DATE         NOT NULL,
    horas        NUMERIC(5,1) NOT NULL CHECK (horas > 0),
    puntaje      INTEGER      NOT NULL CHECK (puntaje >= 0),
    nro_afa      INTEGER      NOT NULL REFERENCES Prueba (nro_afa),
    nro_registro VARCHAR(20)  NOT NULL,
    nro_modelo   VARCHAR(20)  NOT NULL,
    dni_tecnico  INTEGER      NOT NULL,
    FOREIGN KEY (nro_registro, nro_modelo) REFERENCES Avion (nro_registro, nro_modelo),
    FOREIGN KEY (dni_tecnico, nro_modelo) REFERENCES Experto (dni, nro_modelo)
);
