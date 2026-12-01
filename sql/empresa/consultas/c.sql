-- 4.c Encuentre los enames de los gerentes que administran los departamentos
-- con los mayores presupuestos. Si un gerente administra más de un
-- departamento, se suman sus presupuestos.

WITH PresupuestoTotalPorGerente AS (
    SELECT managerid, SUM(budget) AS presupuesto_total
    FROM Dept
    GROUP BY managerid
)
SELECT E.ename
FROM Emp E
JOIN PresupuestoTotalPorGerente P ON E.eid = P.managerid
WHERE P.presupuesto_total = (SELECT MAX(presupuesto_total) FROM PresupuestoTotalPorGerente);
