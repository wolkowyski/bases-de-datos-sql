-- Unit 2, guide, exercise 5: musicians, instruments, albums and songs of a label.
-- The phone belongs to the address: no address can have two.
-- Not in the tables: every song has a performer and every album has a song.
CREATE TABLE Domicilio (
    direccion VARCHAR(80) NOT NULL PRIMARY KEY,
    telefono  VARCHAR(20) NOT NULL
);

CREATE TABLE Musico (
    dni       INTEGER     PRIMARY KEY,
    nombre    VARCHAR(40) NOT NULL,
    direccion VARCHAR(80) NOT NULL REFERENCES Domicilio (direccion)
);

CREATE TABLE Instrumento (
    id_instrumento INTEGER     PRIMARY KEY,
    nombre         VARCHAR(40) NOT NULL,
    clave_musical  VARCHAR(20) NOT NULL
);

CREATE TABLE Album (
    id_album        INTEGER     PRIMARY KEY,
    titulo          VARCHAR(80) NOT NULL,
    fecha_copyright DATE        NOT NULL,
    formato         VARCHAR(20) NOT NULL,
    dni_productor   INTEGER     NOT NULL REFERENCES Musico (dni)
);

CREATE TABLE Cancion (
    id_cancion INTEGER     PRIMARY KEY,
    titulo     VARCHAR(80) NOT NULL,
    autor      VARCHAR(40) NOT NULL,
    id_album   INTEGER     REFERENCES Album (id_album)
);

CREATE TABLE Toca (
    dni            INTEGER NOT NULL REFERENCES Musico (dni),
    id_instrumento INTEGER NOT NULL REFERENCES Instrumento (id_instrumento),
    PRIMARY KEY (dni, id_instrumento)
);

CREATE TABLE Interpreta (
    dni        INTEGER NOT NULL REFERENCES Musico (dni),
    id_cancion INTEGER NOT NULL REFERENCES Cancion (id_cancion),
    PRIMARY KEY (dni, id_cancion)
);
