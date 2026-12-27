-- 5.7 Para las canciones sin álbum cargado, arme una etiqueta con la forma
-- "Artista - Título (sin álbum)".

-- NULL is not equal to anything, not even to NULL: it needs IS NULL.
SELECT a.nombre || ' - ' || c.titulo || ' (sin álbum)' AS etiqueta
FROM Cancion c
INNER JOIN Artista a ON c.id_artista = a.id_artista
WHERE c.album IS NULL;
