-- 3.h Para cada miembro de la facultad que dicta clases en el aula R128,
-- liste su nombre y el total de clases que dicta allí.

-- The guide's wording ("toma clases en el aula R128") is ambiguous. The group
-- counted the classes each faculty member teaches in R128. The textbook
-- version of this exercise (Ramakrishnan 5.2.8) asks instead for faculty who
-- teach only in R128.
SELECT f.fname, COUNT(c.name) AS total_clases
FROM Faculty f
INNER JOIN Class c ON f.fid = c.fid
WHERE c.room = 'R128'
GROUP BY f.fid, f.fname;
