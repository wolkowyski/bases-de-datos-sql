-- Unit 2, guide, exercise 8: artists, works, groups and customers of a gallery.
CREATE TABLE Artista (
    nombre           VARCHAR(40) NOT NULL PRIMARY KEY,
    lugar_nacimiento VARCHAR(40) NOT NULL,
    edad             INTEGER     NOT NULL,
    estilo           VARCHAR(40) NOT NULL
);

CREATE TABLE Obra (
    titulo  VARCHAR(80)   NOT NULL PRIMARY KEY,
    anio    INTEGER       NOT NULL,
    tipo    VARCHAR(40)   NOT NULL,
    precio  NUMERIC(12,2) NOT NULL CHECK (precio > 0),
    artista VARCHAR(40)   NOT NULL REFERENCES Artista (nombre)
);

CREATE TABLE Grupo (
    nombre VARCHAR(40) NOT NULL PRIMARY KEY
);

CREATE TABLE Cliente (
    nombre        VARCHAR(40)   NOT NULL PRIMARY KEY,
    direccion     VARCHAR(80)   NOT NULL,
    total_gastado NUMERIC(14,2) NOT NULL CHECK (total_gastado >= 0)
);

CREATE TABLE Clasifica (
    titulo VARCHAR(80) NOT NULL REFERENCES Obra (titulo),
    grupo  VARCHAR(40) NOT NULL REFERENCES Grupo (nombre),
    PRIMARY KEY (titulo, grupo)
);

CREATE TABLE Prefiere_artista (
    cliente VARCHAR(40) NOT NULL REFERENCES Cliente (nombre),
    artista VARCHAR(40) NOT NULL REFERENCES Artista (nombre),
    PRIMARY KEY (cliente, artista)
);

CREATE TABLE Prefiere_grupo (
    cliente VARCHAR(40) NOT NULL REFERENCES Cliente (nombre),
    grupo   VARCHAR(40) NOT NULL REFERENCES Grupo (nombre),
    PRIMARY KEY (cliente, grupo)
);
