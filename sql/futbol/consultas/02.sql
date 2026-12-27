-- 6.2 Nombre de los jugadores que jugaron, o juegan, en el Deportivo Cali
-- durante más de cuatro años seguidos.

-- A finished stay has its seasons. For the current one, NULL, the years are
-- counted up to 2019.
SELECT DISTINCT j.nombre
FROM Jugador j
INNER JOIN JugoEn je ON j.noJugador = je.noJugador
INNER JOIN Equipo e ON je.noEquipo = e.noEquipo
WHERE e.nombre = 'Deportivo Cali'
  AND COALESCE(je.temporadas, 2019 - je.añoDesde) > 4;
