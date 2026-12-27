-- 5.10 Liste los usuarios con más reproducciones que el promedio de
-- reproducciones por usuario.

-- The average counts every user, also the ones who never played anything. The
-- product by 1.0 avoids the division between integers, which drops decimals.
SELECT u.nombre, COUNT(*) AS reproducciones
FROM Usuario u
INNER JOIN Reproduccion r ON u.id_usuario = r.id_usuario
GROUP BY u.id_usuario, u.nombre
HAVING COUNT(*) > (SELECT COUNT(*) FROM Reproduccion) * 1.0 / (SELECT COUNT(*) FROM Usuario);
