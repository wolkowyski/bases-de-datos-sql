-- 3.f Para cada nivel, liste el nivel y el promedio de edad de los
-- estudiantes de ese nivel.

SELECT level, AVG(age) AS promedio_edad
FROM Student
GROUP BY level;
