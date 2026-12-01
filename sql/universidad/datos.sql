-- Sample data:
--   I. Teach teaches in every room that has a class (R20, R15 and R128).
--   S. Paz teaches nothing, so the combined enrollment of her classes is 0.
--   Ana and Pedro take two classes that meet at the same time (MWF 10).
--   Nico is not enrolled in anything.
--   At age 20 there is a tie between JR and SO.
INSERT INTO Faculty (fid, fname, deptid) VALUES
    (1, 'I. Teach', 10),
    (2, 'M. Gomez', 10),
    (3, 'R. Lopez', 20),
    (4, 'S. Paz',   20);

INSERT INTO Class (name, meets_at, room, fid) VALUES
    ('Bases de Datos',      'MWF 10', 'R20',  1),
    ('Algoritmos',          'TT 14',  'R15',  1),
    ('Disenio de Sistemas', 'MWF 8',  'R128', 1),
    ('Fisica I',            'MWF 10', 'R15',  2),
    ('Analisis Numerico',   'TT 9',   'R128', 3);

INSERT INTO Student (snum, sname, major, level, age) VALUES
    (1, 'Ana Sosa',   'Sistemas',  'JR', 20),
    (2, 'Luis Diaz',  'Sistemas',  'JR', 21),
    (3, 'Marta Ruiz', 'Civil',     'SR', 22),
    (4, 'Pedro Gil',  'Quimica',   'FR', 18),
    (5, 'Sofia Rey',  'Sistemas',  'FR', 18),
    (6, 'Tomas Paz',  'Electrica', 'SO', 19),
    (7, 'Julia Vera', 'Sistemas',  'SO', 18),
    (8, 'Nico Lago',  'Civil',     'SR', 23),
    (9, 'Ema Rios',   'Quimica',   'SO', 20);

INSERT INTO Inscripto (snum, cname) VALUES
    (1, 'Bases de Datos'), (2, 'Bases de Datos'), (3, 'Bases de Datos'),
    (4, 'Bases de Datos'), (5, 'Bases de Datos'), (6, 'Bases de Datos'),
    (1, 'Algoritmos'), (7, 'Algoritmos'), (9, 'Algoritmos'),
    (1, 'Fisica I'), (4, 'Fisica I'),
    (3, 'Analisis Numerico'),
    (2, 'Disenio de Sistemas');
