-- Unit 2, scenario 2: employees, their customers, their projects and who supervises them.
-- Supervisa is a column: each employee has one supervisor at most.
CREATE TABLE Empleado (
    id_empleado   INTEGER     PRIMARY KEY,
    DNI           INTEGER     NOT NULL UNIQUE,
    nombre        VARCHAR(40) NOT NULL,
    apellido      VARCHAR(40) NOT NULL,
    telefono      VARCHAR(20) NOT NULL,
    id_supervisor INTEGER     REFERENCES Empleado (id_empleado),
    CHECK (id_supervisor <> id_empleado)
);

CREATE TABLE Cliente (
    DNI      INTEGER     PRIMARY KEY,
    nombre   VARCHAR(40) NOT NULL,
    apellido VARCHAR(40) NOT NULL,
    telefono VARCHAR(20) NOT NULL
);

CREATE TABLE Proyecto (
    id_proyecto  INTEGER     PRIMARY KEY,
    nombre       VARCHAR(40) NOT NULL,
    fecha_inicio DATE        NOT NULL
);

CREATE TABLE Atiende (
    id_empleado INTEGER NOT NULL REFERENCES Empleado (id_empleado),
    dni_cliente INTEGER NOT NULL REFERENCES Cliente (DNI),
    PRIMARY KEY (id_empleado, dni_cliente)
);

CREATE TABLE Trabaja (
    id_empleado INTEGER NOT NULL REFERENCES Empleado (id_empleado),
    id_proyecto INTEGER NOT NULL REFERENCES Proyecto (id_proyecto),
    PRIMARY KEY (id_empleado, id_proyecto)
);
