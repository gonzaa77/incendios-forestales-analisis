-- Focos de calor por jurisdicción (2017-2026)
SELECT
    jurisdiccion,
    SUM(CAST(NULLIF(cantidad_focos, '\N') AS INTEGER)) AS focos_2017_2026
FROM focos_calor_jur_anio
WHERE CAST(ano AS INTEGER) BETWEEN 2017 AND 2026
GROUP BY jurisdiccion
ORDER BY focos_2017_2026 DESC;