-- 7.6 Muestre la mayor cantidad de facturas hechas por un mismo vendedor.

-- An aggregate of an aggregate: MAX(COUNT(*)) is not allowed, so the count goes
-- in a subquery.
SELECT MAX(cantidad) AS maximo
FROM (
    SELECT COUNT(*) AS cantidad
    FROM Facturas
    GROUP BY codven
) AS por_vendedor;
