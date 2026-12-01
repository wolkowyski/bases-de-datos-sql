-- 3.i Encuentre los nombres de los estudiantes inscriptos en el máximo número
-- de clases.

SELECT s.sname
FROM Student s
INNER JOIN Inscripto i ON s.snum = i.snum
GROUP BY s.snum, s.sname
HAVING COUNT(i.cname) = (
    SELECT MAX(conteo)
    FROM (
        SELECT COUNT(cname) AS conteo
        FROM Inscripto
        GROUP BY snum
    ) AS subconsulta
);
