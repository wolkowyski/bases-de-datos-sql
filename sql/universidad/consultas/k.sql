-- 3.k Para cada valor de edad que aparezca en Student, encuentre el nivel que
-- aparece más a menudo. Por ejemplo, si hay más estudiantes de nivel FR con
-- 18 años que de los niveles SR, JR o SO, se debe imprimir el par (18, FR).

-- Count students per (age, level) and keep, for each age, the levels whose
-- count equals the maximum for that age (ties return every tied level).
WITH ConteoPorEdadNivel AS (
    SELECT age, level, COUNT(*) AS cantidad
    FROM Student
    GROUP BY age, level
)
SELECT c1.age, c1.level
FROM ConteoPorEdadNivel c1
WHERE c1.cantidad = (
    SELECT MAX(c2.cantidad)
    FROM ConteoPorEdadNivel c2
    WHERE c2.age = c1.age
);
