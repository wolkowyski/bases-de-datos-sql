-- 6.1 Nombre y teléfono de los entrenadores que dirigen a su equipo actual
-- desde hace más de cinco años.

-- DISTINCT: someone could be coaching two teams at once.
SELECT DISTINCT e.nombre, e.telefono
FROM Entrenador e
INNER JOIN Dirigio d ON e.nombre = d.nombre
WHERE d.temporadas IS NULL
  AND 2019 - d.añoDesde > 5;
