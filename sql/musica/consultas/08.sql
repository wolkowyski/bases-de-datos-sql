-- 5.8 Liste las canciones que duran más que el promedio de todo el catálogo.

SELECT titulo, duracion_seg
FROM Cancion
WHERE duracion_seg > (SELECT AVG(duracion_seg) FROM Cancion);
