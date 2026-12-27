-- Unit 3, more exercises: the given relational schema, written in SQL with the
-- actions of each foreign key.
CREATE TABLE Empleados (
    dni               INTEGER       PRIMARY KEY,
    nombre_y_apellido VARCHAR(50)   NOT NULL,
    salario           NUMERIC(12,2),
    telefono          VARCHAR(20)
);

CREATE TABLE Contratados (
    dni   INTEGER PRIMARY KEY REFERENCES Empleados (dni) ON UPDATE CASCADE ON DELETE RESTRICT,
    desde DATE    NOT NULL,
    hasta DATE,
    CHECK (hasta >= desde)
);

CREATE TABLE De_planta (
    dni INTEGER PRIMARY KEY REFERENCES Empleados (dni) ON UPDATE CASCADE ON DELETE RESTRICT
);

CREATE TABLE Departamentos (
    nro_dto       INTEGER       PRIMARY KEY,
    nombre_dto    VARCHAR(50)   NOT NULL,
    presupuesto   NUMERIC(14,2),
    administrador INTEGER       NOT NULL UNIQUE REFERENCES Empleados (dni),
    desde         DATE
);

CREATE TABLE Hijos (
    padre  INTEGER     NOT NULL REFERENCES Empleados (dni) ON UPDATE CASCADE ON DELETE CASCADE,
    nombre VARCHAR(50) NOT NULL,
    edad   INTEGER,
    PRIMARY KEY (padre, nombre)
);

CREATE TABLE Disciplinas (
    nombre VARCHAR(20)   NOT NULL PRIMARY KEY,
    costo  NUMERIC(10,2)
);

CREATE TABLE Practican (
    padre      INTEGER     NOT NULL,
    hijo       VARCHAR(50) NOT NULL,
    disciplina VARCHAR(20) NOT NULL REFERENCES Disciplinas (nombre) ON UPDATE CASCADE ON DELETE RESTRICT,
    PRIMARY KEY (padre, hijo, disciplina),
    FOREIGN KEY (padre, hijo) REFERENCES Hijos (padre, nombre) ON UPDATE CASCADE ON DELETE CASCADE
);

CREATE TABLE Trabajan_en (
    empleado   INTEGER NOT NULL REFERENCES Empleados (dni),
    depto      INTEGER NOT NULL REFERENCES Departamentos (nro_dto),
    desde      DATE    NOT NULL,
    emp_planta INTEGER REFERENCES De_planta (dni),
    PRIMARY KEY (empleado, depto)
);
