-- 4.e Encuentre los managerids de los gerentes que controlan los mayores
-- presupuestos.

WITH PresupuestoTotalPorGerente AS (
    SELECT managerid, SUM(budget) AS presupuesto_total
    FROM Dept
    GROUP BY managerid
)
SELECT managerid
FROM PresupuestoTotalPorGerente
WHERE presupuesto_total = (SELECT MAX(presupuesto_total) FROM PresupuestoTotalPorGerente);
