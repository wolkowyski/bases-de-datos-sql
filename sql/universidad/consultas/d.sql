-- 3.d Encuentre los nombres de los miembros de la facultad que dictan clases
-- en cada aula en la cual se dicta alguna clase.

-- A relational division: a faculty member qualifies when no room with classes is
-- left after removing the rooms where they teach.
SELECT f.fname
FROM Faculty f
WHERE NOT EXISTS (
    SELECT c1.room FROM Class c1
    EXCEPT
    SELECT c2.room FROM Class c2 WHERE c2.fid = f.fid
);
