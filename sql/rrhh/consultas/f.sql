-- 8.f Encuentre los nombres de los gerentes que administran solo departamentos
-- con presupuestos de más de $10.000.000, pero al menos uno de ellos con
-- presupuesto menor a $15.000.000.

SELECT E.enombre
FROM Empleados E
JOIN Departamentos D ON E.ide = D.idadm
GROUP BY E.ide, E.enombre
HAVING MIN(D.presupuesto) > 10000000
   AND MIN(D.presupuesto) < 15000000;
