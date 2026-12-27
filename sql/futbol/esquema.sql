-- Teams, players and coaches of a football league (practice schema 6).
-- temporadas is NULL while the player or the coach is still in the team.
CREATE TABLE Equipo (
    noEquipo INTEGER     PRIMARY KEY,
    ciudad   VARCHAR(40) NOT NULL,
    nombre   VARCHAR(40) NOT NULL
);

CREATE TABLE Jugador (
    noJugador INTEGER     PRIMARY KEY,
    nombre    VARCHAR(40) NOT NULL,
    edad      INTEGER     NOT NULL
);

CREATE TABLE Entrenador (
    nombre    VARCHAR(40) NOT NULL PRIMARY KEY,
    telefono  VARCHAR(20) NOT NULL,
    direccion VARCHAR(60) NOT NULL
);

CREATE TABLE JugoEn (
    noEquipo   INTEGER NOT NULL REFERENCES Equipo (noEquipo),
    noJugador  INTEGER NOT NULL REFERENCES Jugador (noJugador),
    añoDesde   INTEGER NOT NULL,
    temporadas INTEGER CHECK (temporadas > 0),
    PRIMARY KEY (noEquipo, noJugador, añoDesde)
);

CREATE TABLE Dirigio (
    nombre     VARCHAR(40) NOT NULL REFERENCES Entrenador (nombre),
    noEquipo   INTEGER     NOT NULL REFERENCES Equipo (noEquipo),
    añoDesde   INTEGER     NOT NULL,
    temporadas INTEGER     CHECK (temporadas > 0),
    PRIMARY KEY (nombre, noEquipo, añoDesde)
);
