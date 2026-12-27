-- 5.9 Liste las canciones que nunca se reprodujeron.

SELECT c.titulo
FROM Cancion c
WHERE NOT EXISTS (
    SELECT 1
    FROM Reproduccion r
    WHERE r.id_cancion = c.id_cancion
);
