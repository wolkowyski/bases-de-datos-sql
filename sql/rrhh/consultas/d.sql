-- 8.d Liste los nombres y las edades de los administradores que controlan más
-- de $15.000.000 de presupuesto en total.

-- The age is the difference between the years, minus one if the birthday of this
-- year is still to come. Dates as text work on every engine.
SELECT E.enombre,
       CAST(SUBSTR(CAST(CURRENT_DATE AS VARCHAR(10)), 1, 4) AS INTEGER)
       - CAST(SUBSTR(CAST(E.fecha_nacimiento AS VARCHAR(10)), 1, 4) AS INTEGER)
       - CASE WHEN SUBSTR(CAST(CURRENT_DATE AS VARCHAR(10)), 6, 5)
                 < SUBSTR(CAST(E.fecha_nacimiento AS VARCHAR(10)), 6, 5)
              THEN 1 ELSE 0 END AS edad
FROM Empleados E
WHERE E.ide IN (
    SELECT idadm
    FROM Departamentos
    GROUP BY idadm
    HAVING SUM(presupuesto) > 15000000
);
