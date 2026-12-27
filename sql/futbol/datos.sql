-- Sample data. The questions are asked in 2019.
--   Acosta played for the six teams, and Ibarra coached all of them.
--   Gómez has six rows but only five teams: he played twice for Unión Norte.
--   Cardozo is the oldest. He is now in Puerto Sur, and left the others.
--   Krause has been in his team for exactly five years.
--   Ferro never played for any team.
INSERT INTO Equipo (noEquipo, ciudad, nombre) VALUES
    (1, 'Cali',      'Deportivo Cali'),
    (2, 'Cali',      'América'),
    (3, 'Bogotá',    'Atlético Capital'),
    (4, 'Costa Sur', 'Marítimo'),
    (5, 'Costa Sur', 'Puerto Sur'),
    (6, 'Medellín',  'Unión Norte');

INSERT INTO Jugador (noJugador, nombre, edad) VALUES
    (1, 'Acosta',  34),
    (2, 'Benítez', 29),
    (3, 'Cardozo', 38),
    (4, 'Duarte',  22),
    (5, 'Escobar', 25),
    (6, 'Ferro',   19),
    (7, 'Gómez',   31);

INSERT INTO Entrenador (nombre, telefono, direccion) VALUES
    ('Ibarra', '555-0101', 'Calle 10 n.º 4'),
    ('Juárez', '555-0102', 'Avenida 3 n.º 25'),
    ('Krause', '555-0103', 'Calle 80 n.º 11'),
    ('Luna',   '555-0104', 'Carrera 7 n.º 9');

INSERT INTO JugoEn (noEquipo, noJugador, añoDesde, temporadas) VALUES
    (1, 1, 2003, 2), (2, 1, 2005, 1), (3, 1, 2006, 2), (4, 1, 2008, 3), (5, 1, 2011, 2), (6, 1, 2013, NULL),
    (1, 2, 2010, 5), (4, 2, 2018, NULL),
    (1, 3, 2000, 4), (3, 3, 2004, 4), (5, 3, 2012, NULL),
    (2, 4, 2015, NULL),
    (1, 5, 2014, NULL),
    (1, 7, 2008, 1), (3, 7, 2009, 1), (4, 7, 2010, 1), (5, 7, 2011, 1), (6, 7, 2012, 2), (6, 7, 2016, 1);

INSERT INTO Dirigio (nombre, noEquipo, añoDesde, temporadas) VALUES
    ('Ibarra', 1, 1998, 3), ('Ibarra', 2, 2001, 2), ('Ibarra', 3, 2003, 1),
    ('Ibarra', 4, 2004, 1), ('Ibarra', 5, 2005, 1), ('Ibarra', 6, 2012, NULL),
    ('Juárez', 4, 2000, 4), ('Juárez', 5, 2004, 3), ('Juárez', 4, 2010, 3),
    ('Krause', 3, 2008, 6), ('Krause', 3, 2014, NULL),
    ('Luna',   2, 2011, NULL);
