-- 5.6 Indique la cantidad de reproducciones de cada mes, con el formato AAAA-
-- MM.

-- Each engine has its own function to format dates. The first seven characters
-- of the date as text work on all of them.
SELECT SUBSTR(CAST(fecha_hora AS VARCHAR(19)), 1, 7) AS mes, COUNT(*) AS reproducciones
FROM Reproduccion
GROUP BY SUBSTR(CAST(fecha_hora AS VARCHAR(19)), 1, 7)
ORDER BY mes;
