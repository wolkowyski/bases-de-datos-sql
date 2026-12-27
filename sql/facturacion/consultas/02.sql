-- 7.2 Código y nombre de los pueblos donde viven al menos un vendedor y un
-- cliente.

-- Two EXISTS instead of two JOIN: a town with 3 clients and 2 sellers would
-- come out six times.
SELECT p.codpue, p.nombre
FROM Pueblos p
WHERE EXISTS (SELECT 1 FROM Vendedores v WHERE v.codpue = p.codpue)
  AND EXISTS (SELECT 1 FROM Clientes c WHERE c.codpue = p.codpue);
