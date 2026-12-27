-- 5.2 Muestre cuántas reproducciones hubo durante junio de 2025.

-- A half-open range: it takes the last second of the month without knowing how
-- many days it has.
SELECT COUNT(*) AS reproducciones
FROM Reproduccion
WHERE fecha_hora >= '2025-06-01' AND fecha_hora < '2025-07-01';
