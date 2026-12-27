-- Unit 2, guide, exercise 4: employees, departments and children.
-- Hijo is a weak entity: when the employee leaves, the children are deleted too.
CREATE TABLE Empleado (
    dni      INTEGER       PRIMARY KEY,
    salario  NUMERIC(12,2) NOT NULL,
    telefono VARCHAR(20)   NOT NULL
);

CREATE TABLE Departamento (
    nro_dto           INTEGER       PRIMARY KEY,
    nombre_dto        VARCHAR(40)   NOT NULL,
    presupuesto       NUMERIC(14,2) NOT NULL,
    dni_administrador INTEGER       NOT NULL REFERENCES Empleado (dni)
);

CREATE TABLE Trabaja (
    dni     INTEGER NOT NULL REFERENCES Empleado (dni),
    nro_dto INTEGER NOT NULL REFERENCES Departamento (nro_dto),
    PRIMARY KEY (dni, nro_dto)
);

CREATE TABLE Hijo (
    dni_empleado INTEGER     NOT NULL REFERENCES Empleado (dni) ON DELETE CASCADE,
    nombre       VARCHAR(40) NOT NULL,
    edad         INTEGER     NOT NULL,
    PRIMARY KEY (dni_empleado, nombre)
);
