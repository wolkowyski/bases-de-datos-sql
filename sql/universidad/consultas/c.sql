-- 3.c Encuentre los nombres de todos los estudiantes que están inscriptos en
-- dos clases que se dictan a la misma hora.

-- Self-join on Inscripto; c1.name <> c2.name avoids comparing a class with itself.
SELECT DISTINCT s.sname
FROM Student s
INNER JOIN Inscripto i1 ON s.snum = i1.snum
INNER JOIN Inscripto i2 ON s.snum = i2.snum
INNER JOIN Class c1 ON i1.cname = c1.name
INNER JOIN Class c2 ON i2.cname = c2.name
WHERE c1.meets_at = c2.meets_at AND c1.name <> c2.name;
