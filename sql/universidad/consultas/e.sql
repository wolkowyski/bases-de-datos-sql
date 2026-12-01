-- 3.e Encuentre los nombres de los miembros de la facultad para quienes la
-- inscripción combinada de los cursos que dictan es menor a cinco.

-- LEFT JOIN keeps faculty with no classes or no students: their total is 0,
-- which is less than five.
SELECT f.fname
FROM Faculty f
LEFT JOIN Class c ON f.fid = c.fid
LEFT JOIN Inscripto i ON c.name = i.cname
GROUP BY f.fid, f.fname
HAVING COUNT(i.snum) < 5;
