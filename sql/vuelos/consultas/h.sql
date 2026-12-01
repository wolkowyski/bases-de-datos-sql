-- 2.h Encuentre los eids de empleados que están certificados para el mayor
-- número de aviones.

WITH ConteoCertificaciones AS (
    SELECT eid, COUNT(aid) AS total_aviones
    FROM Certificados
    GROUP BY eid
)
SELECT eid
FROM ConteoCertificaciones
WHERE total_aviones = (SELECT MAX(total_aviones) FROM ConteoCertificaciones);
