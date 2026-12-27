-- 3.h Para cada miembro de la facultad que dicta clases en el aula R128,
-- liste su nombre y el total de clases que dicta allí.

-- WHERE keeps only the classes in R128 before counting, so a faculty member who
-- also teaches in other rooms gets the number of classes given in this one.
SELECT f.fname, COUNT(c.name) AS total_clases
FROM Faculty f
INNER JOIN Class c ON f.fid = c.fid
WHERE c.room = 'R128'
GROUP BY f.fid, f.fname;
