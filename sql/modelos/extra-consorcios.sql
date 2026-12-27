-- Unit 2, more scenarios: the buildings that a law firm administers.
-- Propiedad, Cuenta and Gasto are weak entities. A company can only charge a
-- building that hired it.
-- Not in the tables: the president and the board members own something in that
-- building, and each property is of one of the three kinds.
CREATE TABLE Administrador (
    dni           INTEGER     PRIMARY KEY,
    nombre        VARCHAR(40) NOT NULL,
    nro_colegiado INTEGER     NOT NULL UNIQUE
);

CREATE TABLE Banco (
    codigo   INTEGER     PRIMARY KEY,
    nombre   VARCHAR(40) NOT NULL,
    contacto VARCHAR(40) NOT NULL
);

CREATE TABLE Cuenta (
    cod_banco  INTEGER       NOT NULL REFERENCES Banco (codigo) ON DELETE CASCADE,
    sucursal   INTEGER       NOT NULL,
    control    INTEGER       NOT NULL,
    nro_cuenta INTEGER       NOT NULL,
    saldo      NUMERIC(14,2) NOT NULL,
    PRIMARY KEY (cod_banco, sucursal, control, nro_cuenta)
);

CREATE TABLE Propietario (
    dni       INTEGER     PRIMARY KEY,
    nombre    VARCHAR(40) NOT NULL,
    apellido  VARCHAR(40) NOT NULL,
    direccion VARCHAR(80) NOT NULL,
    telefono  VARCHAR(20) NOT NULL
);

CREATE TABLE Inquilino (
    dni      INTEGER     PRIMARY KEY,
    nombre   VARCHAR(40) NOT NULL,
    apellido VARCHAR(40) NOT NULL,
    telefono VARCHAR(20) NOT NULL
);

CREATE TABLE Consorcio (
    codigo            INTEGER       PRIMARY KEY,
    nombre            VARCHAR(40)   NOT NULL,
    calle             VARCHAR(80)   NOT NULL,
    codigo_postal     VARCHAR(20)   NOT NULL,
    localidad         VARCHAR(40)   NOT NULL,
    dni_administrador INTEGER       NOT NULL REFERENCES Administrador (dni),
    honorarios        NUMERIC(12,2) NOT NULL,
    dni_presidente    INTEGER       NOT NULL REFERENCES Propietario (dni),
    cod_banco         INTEGER       NOT NULL,
    sucursal          INTEGER       NOT NULL,
    control           INTEGER       NOT NULL,
    nro_cuenta        INTEGER       NOT NULL,
    UNIQUE (cod_banco, sucursal, control, nro_cuenta),
    FOREIGN KEY (cod_banco, sucursal, control, nro_cuenta) REFERENCES Cuenta (cod_banco, sucursal, control, nro_cuenta)
);

CREATE TABLE Vocal (
    cod_consorcio INTEGER NOT NULL REFERENCES Consorcio (codigo),
    dni           INTEGER NOT NULL REFERENCES Propietario (dni),
    PRIMARY KEY (cod_consorcio, dni)
);

CREATE TABLE Propiedad (
    cod_consorcio   INTEGER      NOT NULL REFERENCES Consorcio (codigo) ON DELETE CASCADE,
    portal          INTEGER      NOT NULL,
    planta          INTEGER      NOT NULL,
    letra           VARCHAR(2)   NOT NULL,
    porcentaje      NUMERIC(5,2) NOT NULL CHECK (porcentaje > 0 AND porcentaje <= 100),
    dni_propietario INTEGER      NOT NULL REFERENCES Propietario (dni),
    dni_inquilino   INTEGER      REFERENCES Inquilino (dni),
    cod_banco       INTEGER      NOT NULL,
    sucursal        INTEGER      NOT NULL,
    control         INTEGER      NOT NULL,
    nro_cuenta      INTEGER      NOT NULL,
    PRIMARY KEY (cod_consorcio, portal, planta, letra),
    FOREIGN KEY (cod_banco, sucursal, control, nro_cuenta) REFERENCES Cuenta (cod_banco, sucursal, control, nro_cuenta)
);

CREATE TABLE Vivienda (
    cod_consorcio INTEGER    NOT NULL,
    portal        INTEGER    NOT NULL,
    planta        INTEGER    NOT NULL,
    letra         VARCHAR(2) NOT NULL,
    habitaciones  INTEGER    NOT NULL,
    PRIMARY KEY (cod_consorcio, portal, planta, letra),
    FOREIGN KEY (cod_consorcio, portal, planta, letra) REFERENCES Propiedad (cod_consorcio, portal, planta, letra)
);

CREATE TABLE Local_comercial (
    cod_consorcio INTEGER     NOT NULL,
    portal        INTEGER     NOT NULL,
    planta        INTEGER     NOT NULL,
    letra         VARCHAR(2)  NOT NULL,
    comercio      VARCHAR(40) NOT NULL,
    horario       VARCHAR(40),
    PRIMARY KEY (cod_consorcio, portal, planta, letra),
    FOREIGN KEY (cod_consorcio, portal, planta, letra) REFERENCES Propiedad (cod_consorcio, portal, planta, letra)
);

CREATE TABLE Oficina (
    cod_consorcio INTEGER     NOT NULL,
    portal        INTEGER     NOT NULL,
    planta        INTEGER     NOT NULL,
    letra         VARCHAR(2)  NOT NULL,
    actividad     VARCHAR(40) NOT NULL,
    PRIMARY KEY (cod_consorcio, portal, planta, letra),
    FOREIGN KEY (cod_consorcio, portal, planta, letra) REFERENCES Propiedad (cod_consorcio, portal, planta, letra)
);

CREATE TABLE Sector (
    nombre VARCHAR(40) NOT NULL PRIMARY KEY
);

CREATE TABLE Empresa (
    cuit      VARCHAR(20) NOT NULL PRIMARY KEY,
    nombre    VARCHAR(40) NOT NULL,
    direccion VARCHAR(80) NOT NULL,
    telefono  VARCHAR(20) NOT NULL,
    contacto  VARCHAR(40) NOT NULL,
    sector    VARCHAR(40) NOT NULL REFERENCES Sector (nombre)
);

CREATE TABLE Contrata (
    cod_consorcio INTEGER     NOT NULL REFERENCES Consorcio (codigo),
    cuit          VARCHAR(20) NOT NULL REFERENCES Empresa (cuit),
    PRIMARY KEY (cod_consorcio, cuit)
);

CREATE TABLE Cuota (
    nro_recibo    INTEGER       PRIMARY KEY,
    fecha         DATE          NOT NULL,
    importe       NUMERIC(12,2) NOT NULL,
    cobrado       VARCHAR(2)    NOT NULL CHECK (cobrado IN ('si', 'no')),
    cod_consorcio INTEGER       NOT NULL,
    portal        INTEGER       NOT NULL,
    planta        INTEGER       NOT NULL,
    letra         VARCHAR(2)    NOT NULL,
    FOREIGN KEY (cod_consorcio, portal, planta, letra) REFERENCES Propiedad (cod_consorcio, portal, planta, letra)
);

CREATE TABLE Gasto (
    cuit          VARCHAR(20)   NOT NULL REFERENCES Empresa (cuit) ON DELETE CASCADE,
    nro_recibo    INTEGER       NOT NULL,
    fecha         DATE          NOT NULL,
    importe       NUMERIC(12,2) NOT NULL,
    cod_consorcio INTEGER       NOT NULL,
    PRIMARY KEY (cuit, nro_recibo),
    FOREIGN KEY (cod_consorcio, cuit) REFERENCES Contrata (cod_consorcio, cuit)
);
