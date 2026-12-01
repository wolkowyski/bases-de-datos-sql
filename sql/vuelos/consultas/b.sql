-- 2.b Encuentre los nombres de pilotos certificados para algún avión Boeing.

SELECT DISTINCT E.ename
FROM Empleados E
JOIN Certificados C ON E.eid = C.eid
JOIN Avión A ON C.aid = A.aid
WHERE A.aname LIKE 'Boeing%';
