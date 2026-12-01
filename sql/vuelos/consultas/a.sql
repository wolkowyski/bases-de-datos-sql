-- 2.a Encuentre los eids de pilotos certificados para algún avión Boeing.

SELECT DISTINCT C.eid
FROM Certificados C
JOIN Avión A ON C.aid = A.aid
WHERE A.aname LIKE 'Boeing%';
