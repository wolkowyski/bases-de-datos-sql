-- Unit 2, scenario 10: a streaming platform.
-- Lista and Episodio are weak entities.
-- Not in the tables: every user has a plan, every device has a user and every
-- content has a director.
CREATE TABLE Usuario (
    id_usuario INTEGER     PRIMARY KEY,
    nombre     VARCHAR(40) NOT NULL,
    apellido   VARCHAR(40) NOT NULL,
    telefono   VARCHAR(20) NOT NULL,
    correo     VARCHAR(80) NOT NULL UNIQUE
);

CREATE TABLE Plan (
    id_plan           INTEGER       PRIMARY KEY,
    tipo              VARCHAR(40)   NOT NULL,
    precio            NUMERIC(10,2) NOT NULL CHECK (precio >= 0),
    cant_dispositivos INTEGER       NOT NULL CHECK (cant_dispositivos > 0)
);

CREATE TABLE Dispositivo (
    id_dispositivo INTEGER     PRIMARY KEY,
    nombre         VARCHAR(40) NOT NULL,
    tipo           VARCHAR(40) NOT NULL
);

CREATE TABLE Contenido (
    id_contenido  INTEGER     PRIMARY KEY,
    titulo        VARCHAR(80) NOT NULL,
    clasificacion VARCHAR(20) NOT NULL,
    fecha_estreno DATE        NOT NULL
);

CREATE TABLE Pelicula (
    id_contenido INTEGER PRIMARY KEY REFERENCES Contenido (id_contenido),
    duracion     INTEGER NOT NULL
);

CREATE TABLE Serie (
    id_contenido    INTEGER PRIMARY KEY REFERENCES Contenido (id_contenido),
    cant_temporadas INTEGER NOT NULL
);

CREATE TABLE Episodio (
    id_contenido INTEGER     NOT NULL REFERENCES Serie (id_contenido) ON DELETE CASCADE,
    nro_episodio INTEGER     NOT NULL,
    titulo       VARCHAR(80) NOT NULL,
    duracion     INTEGER     NOT NULL,
    PRIMARY KEY (id_contenido, nro_episodio)
);

CREATE TABLE Profesional (
    DNI      INTEGER     PRIMARY KEY,
    nombre   VARCHAR(40) NOT NULL,
    apellido VARCHAR(40) NOT NULL
);

CREATE TABLE Lista (
    id_usuario INTEGER     NOT NULL REFERENCES Usuario (id_usuario) ON DELETE CASCADE,
    nombre     VARCHAR(40) NOT NULL,
    PRIMARY KEY (id_usuario, nombre)
);

CREATE TABLE Se_suscribe (
    id_usuario INTEGER     NOT NULL REFERENCES Usuario (id_usuario),
    id_plan    INTEGER     NOT NULL REFERENCES Plan (id_plan),
    estado     VARCHAR(10) NOT NULL CHECK (estado IN ('activo', 'cancelado')),
    PRIMARY KEY (id_usuario, id_plan)
);

CREATE TABLE Registra (
    id_usuario     INTEGER NOT NULL REFERENCES Usuario (id_usuario),
    id_dispositivo INTEGER NOT NULL REFERENCES Dispositivo (id_dispositivo),
    PRIMARY KEY (id_usuario, id_dispositivo)
);

CREATE TABLE Recomienda (
    id_recomienda  INTEGER NOT NULL REFERENCES Usuario (id_usuario),
    id_recomendado INTEGER NOT NULL REFERENCES Usuario (id_usuario),
    PRIMARY KEY (id_recomienda, id_recomendado),
    CHECK (id_recomienda <> id_recomendado)
);

CREATE TABLE Visualiza (
    id_usuario     INTEGER NOT NULL REFERENCES Usuario (id_usuario),
    id_contenido   INTEGER NOT NULL REFERENCES Contenido (id_contenido),
    id_dispositivo INTEGER NOT NULL REFERENCES Dispositivo (id_dispositivo),
    PRIMARY KEY (id_usuario, id_contenido, id_dispositivo)
);

CREATE TABLE Actua (
    dni          INTEGER NOT NULL REFERENCES Profesional (DNI),
    id_contenido INTEGER NOT NULL REFERENCES Contenido (id_contenido),
    PRIMARY KEY (dni, id_contenido)
);

CREATE TABLE Dirige (
    dni          INTEGER NOT NULL REFERENCES Profesional (DNI),
    id_contenido INTEGER NOT NULL REFERENCES Contenido (id_contenido),
    PRIMARY KEY (dni, id_contenido)
);
