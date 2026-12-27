-- Unit 2, scenario 5: the staff of a hospital and its patients.
-- The hierarchy has a table for each entity, all with the same key.
-- Not in the tables: every patient is treated by at least one doctor.
CREATE TABLE Personal (
    id_personal INTEGER     PRIMARY KEY,
    nombre      VARCHAR(40) NOT NULL,
    apellido    VARCHAR(40) NOT NULL,
    telefono    VARCHAR(20) NOT NULL,
    direccion   VARCHAR(80) NOT NULL
);

CREATE TABLE Doctor (
    id_personal  INTEGER     PRIMARY KEY REFERENCES Personal (id_personal),
    especialidad VARCHAR(40) NOT NULL
);

CREATE TABLE Enfermero (
    id_personal INTEGER     PRIMARY KEY REFERENCES Personal (id_personal),
    sector      VARCHAR(40) NOT NULL,
    turno       VARCHAR(20) NOT NULL
);

CREATE TABLE Administrativo (
    id_personal INTEGER     PRIMARY KEY REFERENCES Personal (id_personal),
    puesto      VARCHAR(40) NOT NULL
);

CREATE TABLE Paciente (
    DNI               INTEGER     PRIMARY KEY,
    nombre            VARCHAR(40) NOT NULL,
    apellido          VARCHAR(40) NOT NULL,
    obra_soc          VARCHAR(40),
    id_administrativo INTEGER     NOT NULL REFERENCES Administrativo (id_personal)
);

CREATE TABLE Atiende (
    id_doctor      INTEGER     NOT NULL REFERENCES Doctor (id_personal),
    dni_paciente   INTEGER     NOT NULL REFERENCES Paciente (DNI),
    diagnostico    VARCHAR(80) NOT NULL,
    fecha_atencion DATE        NOT NULL,
    PRIMARY KEY (id_doctor, dni_paciente)
);

CREATE TABLE Cuida (
    id_enfermero INTEGER NOT NULL REFERENCES Enfermero (id_personal),
    dni_paciente INTEGER NOT NULL REFERENCES Paciente (DNI),
    PRIMARY KEY (id_enfermero, dni_paciente)
);
