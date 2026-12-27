-- Sample data:
--   June 2025 has a play in its first second and another one in its last. The
--   ones right before and right after belong to May and July.
--   Rock has exactly 5 plays, so it does not have more than 5.
--   Elsa never played anything: she lowers the average per user.
--   Four songs were never played.
INSERT INTO Artista (id_artista, nombre, pais, anio_debut) VALUES
    (1, 'Los Litoraleños', 'Argentina', 1998),
    (2, 'Mora Vidal',      'Uruguay',   2015),
    (3, 'Río Adentro',     'Argentina', NULL);

INSERT INTO Usuario (id_usuario, nombre, email, provincia, plan, fecha_alta) VALUES
    (1, 'Ana',   'ana@example.com',   'Chaco',      'Premium',  '2024-03-10'),
    (2, 'Bruno', 'bruno@example.com', 'Corrientes', 'Free',     '2024-05-22'),
    (3, 'Carla', 'carla@example.com', 'Chaco',      'Familiar', '2023-11-01'),
    (4, 'Darío', 'dario@example.com', 'Misiones',   'Premium',  '2025-01-15'),
    (5, 'Elsa',  'elsa@example.com',  'Formosa',    'Free',     '2025-04-01');

INSERT INTO Cancion (id_cancion, titulo, id_artista, genero, duracion_seg, anio, album) VALUES
    ( 1, 'Madrugada',     1, 'Chamamé',     200, 2001, 'Costa'),
    ( 2, 'Monte adentro', 1, 'Chamamé',     260, 2004, NULL),
    ( 3, 'Siesta',        1, 'Chamamé',     180, 2001, 'Costa'),
    ( 4, 'Marea',         2, 'Pop',         210, 2018, 'Sal'),
    ( 5, 'Luces',         2, 'Pop',         190, 2018, 'Sal'),
    ( 6, 'Otra vuelta',   2, 'Pop',         240, 2020, NULL),
    ( 7, 'Barro',         3, 'Rock',        300, 2010, 'Crecida'),
    ( 8, 'Kilómetro mil', 3, 'Rock',        220, NULL, NULL),
    ( 9, 'Al margen',     3, 'Rock',        200, 2010, 'Crecida'),
    (10, 'Sur',           2, 'Electrónica', 400, 2018, 'Sal'),
    (11, 'Domingo',       2, 'Pop',         150, 2018, 'Sal');

INSERT INTO Reproduccion (id_reproduccion, id_usuario, id_cancion, fecha_hora, dispositivo, segundos_escuchados) VALUES
    ( 1, 1, 1, '2025-05-31 23:59:59', 'Movil',   200),
    ( 2, 1, 1, '2025-06-01 00:00:00', 'Movil',   200),
    ( 3, 1, 4, '2025-06-10 20:30:00', 'SmartTV', 210),
    ( 4, 1, 7, '2025-06-11 08:15:00', 'Auto',    120),
    ( 5, 1, 1, '2025-06-30 23:59:59', 'Movil',   200),
    ( 6, 2, 1, '2025-07-01 00:00:00', 'Web',     200),
    ( 7, 2, 4, '2025-06-15 10:00:00', 'Web',     210),
    ( 8, 2, 4, '2025-06-16 10:00:00', NULL,       30),
    ( 9, 3, 4, '2025-05-20 18:45:00', 'Movil',   210),
    (10, 3, 5, '2025-06-02 14:00:00', 'SmartTV', 190),
    (11, 3, 2, '2025-06-03 14:05:00', 'SmartTV', 260),
    (12, 4, 7, '2025-07-04 07:45:00', 'Auto',    300),
    (13, 4, 7, '2025-07-05 07:45:00', 'Auto',    300),
    (14, 1, 5, '2025-07-06 21:00:00', 'Movil',   190),
    (15, 3, 3, '2025-07-07 16:20:00', NULL,      180),
    (16, 2, 8, '2025-06-20 12:00:00', 'Web',     220),
    (17, 4, 8, '2025-07-08 07:50:00', 'Auto',    220);
