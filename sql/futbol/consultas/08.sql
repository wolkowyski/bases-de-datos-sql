-- 6.8 Para los entrenadores con más de diez años de experiencia acumulada, su
-- nombre y la mayor cantidad de temporadas que dirigieron a un mismo club.

-- First the seasons of each coach in each club, adding up all his stays. Then,
-- for each coach, the total and the largest one.
WITH PorClub AS (
    SELECT nombre, noEquipo, SUM(COALESCE(temporadas, 2019 - añoDesde)) AS en_el_club
    FROM Dirigio
    GROUP BY nombre, noEquipo
)
SELECT nombre, MAX(en_el_club) AS mayor_en_un_club
FROM PorClub
GROUP BY nombre
HAVING SUM(en_el_club) > 10;
