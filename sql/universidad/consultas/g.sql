-- 3.g Para todos los niveles excepto JR, liste el nivel y el promedio de edad
-- de los estudiantes de ese nivel.

-- WHERE filters rows before grouping; HAVING level <> 'JR' would also work,
-- but it would build the JR group only to discard it.
SELECT level, AVG(age) AS promedio_edad
FROM Student
WHERE level <> 'JR'
GROUP BY level;
