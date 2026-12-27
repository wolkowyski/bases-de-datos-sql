-- 6.3 Nombre de los jugadores que estuvieron en un equipo dirigido alguna vez
-- por un entrenador que también dirigió a algún equipo de Bogotá.

-- Read from the end: teams of Bogotá, their coaches, every team of those
-- coaches, and the players of those teams.
SELECT DISTINCT j.nombre
FROM Jugador j
INNER JOIN JugoEn je ON j.noJugador = je.noJugador
WHERE je.noEquipo IN (
    SELECT d.noEquipo
    FROM Dirigio d
    WHERE d.nombre IN (
        SELECT d2.nombre
        FROM Dirigio d2
        INNER JOIN Equipo e ON d2.noEquipo = e.noEquipo
        WHERE e.ciudad = 'Bogotá'
    )
);
