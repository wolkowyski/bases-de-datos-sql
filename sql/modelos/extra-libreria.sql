-- Unit 2, more scenarios: a shop that sells course notes on the internet.
-- Tema and Apunte are weak entities. The card of a purchase carries the email of the
-- customer, so nobody can pay with the card of someone else.
-- Not in the tables: notes have an author and a topic, a course has a topic, and at
-- least one topic of the notes is also of their course.
CREATE TABLE Area (
    nombre VARCHAR(40) NOT NULL PRIMARY KEY
);

CREATE TABLE Tema (
    area             VARCHAR(40) NOT NULL REFERENCES Area (nombre) ON DELETE CASCADE,
    nombre           VARCHAR(40) NOT NULL,
    area_principal   VARCHAR(40),
    nombre_principal VARCHAR(40),
    PRIMARY KEY (area, nombre),
    FOREIGN KEY (area_principal, nombre_principal) REFERENCES Tema (area, nombre)
);

CREATE TABLE Asignatura (
    codigo INTEGER     PRIMARY KEY,
    nombre VARCHAR(40) NOT NULL
);

CREATE TABLE Apunte (
    cod_asignatura INTEGER       NOT NULL REFERENCES Asignatura (codigo) ON DELETE CASCADE,
    titulo         VARCHAR(80)   NOT NULL,
    fecha_edicion  DATE          NOT NULL,
    costo          NUMERIC(10,2) NOT NULL CHECK (costo >= 0),
    PRIMARY KEY (cod_asignatura, titulo)
);

CREATE TABLE Persona (
    email  VARCHAR(80) NOT NULL PRIMARY KEY,
    nombre VARCHAR(40) NOT NULL
);

CREATE TABLE Autor (
    email      VARCHAR(80)  NOT NULL PRIMARY KEY REFERENCES Persona (email),
    instituto  VARCHAR(40)  NOT NULL,
    curriculum VARCHAR(500) NOT NULL
);

CREATE TABLE Cliente (
    email     VARCHAR(80) NOT NULL PRIMARY KEY REFERENCES Persona (email),
    direccion VARCHAR(80) NOT NULL,
    cedula    VARCHAR(20) NOT NULL UNIQUE,
    telefono  VARCHAR(20) NOT NULL
);

CREATE TABLE Tarjeta (
    marca       VARCHAR(20) NOT NULL,
    numero      VARCHAR(20) NOT NULL,
    vencimiento DATE        NOT NULL,
    email       VARCHAR(80) NOT NULL REFERENCES Cliente (email),
    PRIMARY KEY (marca, numero),
    UNIQUE (marca, numero, email)
);

CREATE TABLE Trata (
    cod_asignatura INTEGER     NOT NULL REFERENCES Asignatura (codigo),
    area           VARCHAR(40) NOT NULL,
    tema           VARCHAR(40) NOT NULL,
    PRIMARY KEY (cod_asignatura, area, tema),
    FOREIGN KEY (area, tema) REFERENCES Tema (area, nombre)
);

CREATE TABLE Aborda (
    cod_asignatura INTEGER     NOT NULL,
    titulo         VARCHAR(80) NOT NULL,
    area           VARCHAR(40) NOT NULL,
    tema           VARCHAR(40) NOT NULL,
    PRIMARY KEY (cod_asignatura, titulo, area, tema),
    FOREIGN KEY (cod_asignatura, titulo) REFERENCES Apunte (cod_asignatura, titulo),
    FOREIGN KEY (area, tema) REFERENCES Tema (area, nombre)
);

CREATE TABLE Escribe (
    email          VARCHAR(80) NOT NULL REFERENCES Autor (email),
    cod_asignatura INTEGER     NOT NULL,
    titulo         VARCHAR(80) NOT NULL,
    PRIMARY KEY (email, cod_asignatura, titulo),
    FOREIGN KEY (cod_asignatura, titulo) REFERENCES Apunte (cod_asignatura, titulo)
);

CREATE TABLE Compra (
    url            VARCHAR(200) NOT NULL PRIMARY KEY,
    inicio         DATE         NOT NULL,
    fin            DATE         NOT NULL,
    email          VARCHAR(80)  NOT NULL REFERENCES Cliente (email),
    cod_asignatura INTEGER      NOT NULL,
    titulo         VARCHAR(80)  NOT NULL,
    marca          VARCHAR(20)  NOT NULL,
    numero         VARCHAR(20)  NOT NULL,
    FOREIGN KEY (cod_asignatura, titulo) REFERENCES Apunte (cod_asignatura, titulo),
    FOREIGN KEY (marca, numero, email) REFERENCES Tarjeta (marca, numero, email),
    CHECK (fin >= inicio)
);
