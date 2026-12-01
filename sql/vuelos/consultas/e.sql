-- 2.e Encuentre los nombres de pilotos que pueden operar aviones con un rango
-- mayor a 3,000 millas pero que NO estén certificados para ningún avión
-- Boeing.

SELECT DISTINCT E.ename
FROM Empleados E
JOIN Certificados C ON E.eid = C.eid
JOIN Avión A ON C.aid = A.aid
WHERE A.cruisingrange > 3000
  AND E.eid NOT IN (
      SELECT C2.eid
      FROM Certificados C2
      JOIN Avión A2 ON C2.aid = A2.aid
      WHERE A2.aname LIKE 'Boeing%'
  );
