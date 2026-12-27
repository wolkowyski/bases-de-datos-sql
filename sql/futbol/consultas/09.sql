-- 6.9 Nombre de los entrenadores que dirigieron a todos los equipos de la
-- ciudad de Costa Sur.

SELECT en.nombre
FROM Entrenador en
WHERE NOT EXISTS (
    SELECT e.noEquipo FROM Equipo e WHERE e.ciudad = 'Costa Sur'
    EXCEPT
    SELECT d.noEquipo FROM Dirigio d WHERE d.nombre = en.nombre
);
