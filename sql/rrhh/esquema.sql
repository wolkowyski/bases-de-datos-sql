-- Employees and the departments where they work or worked (practice schema 8).
-- hasta is NULL while the employee is still in the department, and idadm is NULL
-- when the department has no manager.
CREATE TABLE Empleados (
    ide              INTEGER       PRIMARY KEY,
    enombre          VARCHAR(40)   NOT NULL,
    fecha_nacimiento DATE          NOT NULL,
    salario          NUMERIC(12,2) NOT NULL
);

CREATE TABLE Departamentos (
    idd         INTEGER       PRIMARY KEY,
    dnombre     VARCHAR(40)   NOT NULL,
    presupuesto NUMERIC(14,2) NOT NULL,
    idadm       INTEGER       REFERENCES Empleados (ide)
);

CREATE TABLE TrabajanEn (
    ide   INTEGER NOT NULL REFERENCES Empleados (ide),
    idd   INTEGER NOT NULL REFERENCES Departamentos (idd),
    desde DATE    NOT NULL,
    hasta DATE,
    PRIMARY KEY (ide, idd, desde),
    CHECK (hasta >= desde)
);
