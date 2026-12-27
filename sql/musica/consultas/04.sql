-- 5.4 Liste las tres canciones más reproducidas, con su título y su cantidad
-- de reproducciones.

-- The title decides the order of a tie, so the answer is always the same.
SELECT c.titulo, COUNT(*) AS reproducciones
FROM Cancion c
INNER JOIN Reproduccion r ON c.id_cancion = r.id_cancion
GROUP BY c.id_cancion, c.titulo
ORDER BY reproducciones DESC, c.titulo
LIMIT 3;
