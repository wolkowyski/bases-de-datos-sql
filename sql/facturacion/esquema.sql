-- Stock and invoices of a company (practice schema 7).
CREATE TABLE Provincias (
    codpro INTEGER     PRIMARY KEY,
    nombre VARCHAR(40) NOT NULL
);

CREATE TABLE Pueblos (
    codpue INTEGER     PRIMARY KEY,
    nombre VARCHAR(40) NOT NULL,
    codpro INTEGER     NOT NULL REFERENCES Provincias (codpro)
);

CREATE TABLE Clientes (
    codcli    INTEGER     PRIMARY KEY,
    nombre    VARCHAR(60) NOT NULL,
    direccion VARCHAR(80) NOT NULL,
    codpostal VARCHAR(8)  NOT NULL,
    codpue    INTEGER     NOT NULL REFERENCES Pueblos (codpue)
);

-- codjefe is another seller, the boss of this one. The boss of all has NULL.
CREATE TABLE Vendedores (
    codven    INTEGER     PRIMARY KEY,
    nombre    VARCHAR(60) NOT NULL,
    direccion VARCHAR(80) NOT NULL,
    codpostal VARCHAR(8)  NOT NULL,
    codpue    INTEGER     NOT NULL REFERENCES Pueblos (codpue),
    codjefe   INTEGER     REFERENCES Vendedores (codven)
);

CREATE TABLE Articulos (
    codart   INTEGER       PRIMARY KEY,
    descrip  VARCHAR(60)   NOT NULL,
    precio   NUMERIC(10,2) NOT NULL CHECK (precio > 0),
    stock    INTEGER       NOT NULL CHECK (stock >= 0),
    stockmin INTEGER       NOT NULL CHECK (stockmin >= 0)
);

CREATE TABLE Facturas (
    codfac INTEGER      PRIMARY KEY,
    fecha  DATE         NOT NULL,
    codcli INTEGER      NOT NULL REFERENCES Clientes (codcli),
    codven INTEGER      NOT NULL REFERENCES Vendedores (codven),
    iva    NUMERIC(4,1) NOT NULL,
    dto    NUMERIC(4,1) NOT NULL
);

CREATE TABLE Lineas_fac (
    codfac INTEGER       NOT NULL REFERENCES Facturas (codfac) ON DELETE CASCADE,
    linea  INTEGER       NOT NULL,
    cant   INTEGER       NOT NULL CHECK (cant > 0),
    codart INTEGER       NOT NULL REFERENCES Articulos (codart),
    precio NUMERIC(10,2) NOT NULL,
    dto    NUMERIC(4,1)  NOT NULL,
    PRIMARY KEY (codfac, linea)
);
