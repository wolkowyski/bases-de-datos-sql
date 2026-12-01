-- 3.b Encuentre los nombres de todas las clases que se dicten en el aula R128
-- o tengan más de cinco estudiantes inscriptos.

-- One condition is on a column and the other on an aggregate, so each goes
-- in its own query and UNION joins them (and removes duplicates).
SELECT name
FROM Class
WHERE room = 'R128'
UNION
SELECT cname AS name
FROM Inscripto
GROUP BY cname
HAVING COUNT(snum) > 5;
