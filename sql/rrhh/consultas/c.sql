-- 8.c Encuentre los nombres de los gerentes que administran los mayores
-- presupuestos. Si un gerente administra más de un departamento, se suman.

WITH TotalPorGerente AS (
    SELECT idadm, SUM(presupuesto) AS total
    FROM Departamentos
    WHERE idadm IS NOT NULL
    GROUP BY idadm
)
SELECT E.enombre
FROM Empleados E
JOIN TotalPorGerente G ON E.ide = G.idadm
WHERE G.total = (SELECT MAX(total) FROM TotalPorGerente);
