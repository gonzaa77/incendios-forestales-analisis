-- Incendios reportados por región (2017-2026)
SELECT
    region,
    SUM(CAST(cantidad_incendios AS INTEGER)) AS incendios_2017_2026
FROM cant_incendios_region
WHERE CAST(ano AS INTEGER) BETWEEN 2017 AND 2026
GROUP BY region
ORDER BY incendios_2017_2026 DESC;