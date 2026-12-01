-- 3.j Encuentre los nombres de los estudiantes no inscriptos en ninguna
-- clase.

SELECT s.sname
FROM Student s
WHERE NOT EXISTS (
    SELECT 1
    FROM Inscripto i
    WHERE i.snum = s.snum
);
