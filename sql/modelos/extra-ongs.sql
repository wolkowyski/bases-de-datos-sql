-- Unit 2, more scenarios: associations, members, workers and projects.
-- The country of the worker is repeated in Asignado: with it, all the projects of a
-- worker are in the same country and of the association where he works.
-- Not in the tables: a member of an association cannot be a worker of it. The yearly
-- contribution is not stored, because it is cuota_mensual by 12.
CREATE TABLE Asociacion (
    cuit             VARCHAR(20) NOT NULL PRIMARY KEY,
    denominacion     VARCHAR(80) NOT NULL,
    direccion        VARCHAR(80) NOT NULL,
    provincia        VARCHAR(40) NOT NULL,
    tipo             VARCHAR(40) NOT NULL,
    utilidad_publica VARCHAR(2)  NOT NULL CHECK (utilidad_publica IN ('si', 'no'))
);

CREATE TABLE Socio (
    dni       INTEGER     PRIMARY KEY,
    nombre    VARCHAR(40) NOT NULL,
    direccion VARCHAR(80) NOT NULL,
    provincia VARCHAR(40) NOT NULL
);

CREATE TABLE Integra (
    cuit          VARCHAR(20)   NOT NULL REFERENCES Asociacion (cuit),
    dni           INTEGER       NOT NULL REFERENCES Socio (dni),
    fecha_alta    DATE          NOT NULL,
    cuota_mensual NUMERIC(10,2) NOT NULL CHECK (cuota_mensual > 0),
    PRIMARY KEY (cuit, dni)
);

CREATE TABLE Trabajador (
    dni           INTEGER     PRIMARY KEY,
    nombre        VARCHAR(40) NOT NULL,
    fecha_ingreso DATE        NOT NULL,
    cuit          VARCHAR(20) NOT NULL REFERENCES Asociacion (cuit),
    pais          VARCHAR(40) NOT NULL,
    UNIQUE (dni, cuit, pais)
);

CREATE TABLE Asalariado (
    dni           INTEGER       PRIMARY KEY REFERENCES Trabajador (dni),
    sueldo        NUMERIC(12,2) NOT NULL,
    cargo         VARCHAR(40)   NOT NULL,
    seguro_social NUMERIC(12,2) NOT NULL,
    impuestos     NUMERIC(5,2)  NOT NULL CHECK (impuestos BETWEEN 0 AND 100)
);

CREATE TABLE Voluntario (
    dni       INTEGER     PRIMARY KEY REFERENCES Trabajador (dni),
    edad      INTEGER     NOT NULL,
    profesion VARCHAR(40) NOT NULL,
    horas     INTEGER     NOT NULL CHECK (horas > 0)
);

CREATE TABLE Proyecto (
    cuit          VARCHAR(20)  NOT NULL REFERENCES Asociacion (cuit) ON DELETE CASCADE,
    nro           INTEGER      NOT NULL,
    pais          VARCHAR(40)  NOT NULL,
    zona          VARCHAR(40)  NOT NULL,
    objetivo      VARCHAR(200) NOT NULL,
    beneficiarios INTEGER      NOT NULL CHECK (beneficiarios >= 0),
    nro_principal INTEGER,
    PRIMARY KEY (cuit, nro),
    UNIQUE (cuit, nro, pais),
    FOREIGN KEY (cuit, nro_principal) REFERENCES Proyecto (cuit, nro),
    CHECK (nro_principal <> nro)
);

CREATE TABLE Asignado (
    dni  INTEGER     NOT NULL,
    cuit VARCHAR(20) NOT NULL,
    nro  INTEGER     NOT NULL,
    pais VARCHAR(40) NOT NULL,
    PRIMARY KEY (dni, cuit, nro),
    FOREIGN KEY (dni, cuit, pais) REFERENCES Trabajador (dni, cuit, pais),
    FOREIGN KEY (cuit, nro, pais) REFERENCES Proyecto (cuit, nro, pais)
);
