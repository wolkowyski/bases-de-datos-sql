-- 3.d Encuentre los nombres de los miembros de la facultad que dictan clases
-- en cada aula en la cual se dicta alguna clase.
--
-- Changed from the delivery: Rewritten as a relational division. The
-- delivered query listed every faculty member with at least one class, which
-- does not check "every room".

-- A faculty member qualifies when no room with classes is left after
-- removing the rooms where they teach.
SELECT f.fname
FROM Faculty f
WHERE NOT EXISTS (
    SELECT c1.room FROM Class c1
    EXCEPT
    SELECT c2.room FROM Class c2 WHERE c2.fid = f.fid
);
