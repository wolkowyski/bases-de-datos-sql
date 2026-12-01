-- 2.i Encuentre los eids de los empleados que están certificados para
-- exactamente tres aviones.

SELECT eid
FROM Certificados
GROUP BY eid
HAVING COUNT(aid) = 3;
