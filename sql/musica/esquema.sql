-- Artists, songs, users and what each user plays (practice schema 5).
-- debut, album and device can be unknown, so they accept NULL.
CREATE TABLE Artista (
    id_artista INTEGER     PRIMARY KEY,
    nombre     VARCHAR(80) NOT NULL,
    pais       VARCHAR(40) NOT NULL,
    anio_debut INTEGER
);

CREATE TABLE Usuario (
    id_usuario INTEGER      PRIMARY KEY,
    nombre     VARCHAR(80)  NOT NULL,
    email      VARCHAR(120) NOT NULL UNIQUE,
    provincia  VARCHAR(40)  NOT NULL,
    plan       VARCHAR(10)  NOT NULL CHECK (plan IN ('Free', 'Premium', 'Familiar')),
    fecha_alta DATE         NOT NULL
);

CREATE TABLE Cancion (
    id_cancion   INTEGER      PRIMARY KEY,
    titulo       VARCHAR(120) NOT NULL,
    id_artista   INTEGER      NOT NULL REFERENCES Artista (id_artista),
    genero       VARCHAR(30)  NOT NULL,
    duracion_seg INTEGER      NOT NULL CHECK (duracion_seg > 0),
    anio         INTEGER,
    album        VARCHAR(120)
);

CREATE TABLE Reproduccion (
    id_reproduccion     INTEGER   PRIMARY KEY,
    id_usuario          INTEGER   NOT NULL REFERENCES Usuario (id_usuario) ON DELETE CASCADE,
    id_cancion          INTEGER   NOT NULL REFERENCES Cancion (id_cancion) ON DELETE CASCADE,
    fecha_hora          TIMESTAMP NOT NULL,
    dispositivo         VARCHAR(10),
    segundos_escuchados INTEGER   NOT NULL CHECK (segundos_escuchados >= 0)
);
