-- Unit 2, guide, exercise 7: patients, doctors, drugs and pharmacies.
-- Droga is a weak entity: two companies can use the same trade name.
-- Prescribe keeps the last prescription of each doctor, patient and drug.
-- Not in the tables: every doctor has a patient and every pharmacy sells something.
CREATE TABLE Medico (
    dni          INTEGER     PRIMARY KEY,
    nombre       VARCHAR(40) NOT NULL,
    especialidad VARCHAR(40) NOT NULL,
    experiencia  INTEGER     NOT NULL CHECK (experiencia >= 0)
);

CREATE TABLE Paciente (
    dni        INTEGER     PRIMARY KEY,
    nombre     VARCHAR(40) NOT NULL,
    direccion  VARCHAR(80) NOT NULL,
    edad       INTEGER     NOT NULL,
    dni_medico INTEGER     NOT NULL REFERENCES Medico (dni)
);

CREATE TABLE Farmaceutica (
    nombre   VARCHAR(40) NOT NULL PRIMARY KEY,
    telefono VARCHAR(20) NOT NULL
);

CREATE TABLE Droga (
    farmaceutica     VARCHAR(40) NOT NULL REFERENCES Farmaceutica (nombre) ON DELETE CASCADE,
    nombre_comercial VARCHAR(40) NOT NULL,
    formula          VARCHAR(80) NOT NULL,
    PRIMARY KEY (farmaceutica, nombre_comercial)
);

CREATE TABLE Farmacia (
    nombre    VARCHAR(40) NOT NULL PRIMARY KEY,
    direccion VARCHAR(80) NOT NULL,
    telefono  VARCHAR(20) NOT NULL
);

CREATE TABLE Vende (
    farmacia     VARCHAR(40)   NOT NULL REFERENCES Farmacia (nombre),
    farmaceutica VARCHAR(40)   NOT NULL,
    droga        VARCHAR(40)   NOT NULL,
    precio       NUMERIC(10,2) NOT NULL CHECK (precio > 0),
    PRIMARY KEY (farmacia, farmaceutica, droga),
    FOREIGN KEY (farmaceutica, droga) REFERENCES Droga (farmaceutica, nombre_comercial) ON DELETE CASCADE
);

CREATE TABLE Prescribe (
    dni_medico   INTEGER     NOT NULL REFERENCES Medico (dni),
    dni_paciente INTEGER     NOT NULL REFERENCES Paciente (dni),
    farmaceutica VARCHAR(40) NOT NULL,
    droga        VARCHAR(40) NOT NULL,
    fecha        DATE        NOT NULL,
    cantidad     INTEGER     NOT NULL CHECK (cantidad > 0),
    PRIMARY KEY (dni_medico, dni_paciente, farmaceutica, droga),
    FOREIGN KEY (farmaceutica, droga) REFERENCES Droga (farmaceutica, nombre_comercial) ON DELETE CASCADE
);

CREATE TABLE Contrata (
    farmacia     VARCHAR(40)  NOT NULL REFERENCES Farmacia (nombre),
    farmaceutica VARCHAR(40)  NOT NULL REFERENCES Farmaceutica (nombre) ON DELETE CASCADE,
    inicio       DATE         NOT NULL,
    fin          DATE         NOT NULL,
    texto        VARCHAR(500) NOT NULL,
    supervisor   VARCHAR(40)  NOT NULL,
    PRIMARY KEY (farmacia, farmaceutica),
    CHECK (fin > inicio)
);
