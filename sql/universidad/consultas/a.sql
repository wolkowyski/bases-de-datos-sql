-- 3.a Encuentre los nombres de todos los estudiantes Juniors (level = JR) que
-- estén inscriptos en una clase dictada por I. Teach.

-- DISTINCT: a junior taking two classes with I. Teach must appear only once.
SELECT DISTINCT s.sname
FROM Student s
INNER JOIN Inscripto i ON s.snum = i.snum
INNER JOIN Class c ON i.cname = c.name
INNER JOIN Faculty f ON c.fid = f.fid
WHERE s.level = 'JR' AND f.fname = 'I. Teach';
