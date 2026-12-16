-- Focos vs. superficie afectada por jurisdicción (2017–2026)
SELECT
    f.jurisdiccion,
    SUM(CAST(NULLIF(f.cantidad_focos, '\N') AS INTEGER)) AS total_focos_17_26,
    ROUND(SUM(CAST(NULLIF(s.hectareas, '\N') AS REAL)), 2) AS total_has_17_26,
    COUNT(NULLIF(s.hectareas, '\N')) AS anios_con_dato_sup
FROM focos_calor_jur_anio f
LEFT JOIN superf_afectada s
    ON f.jurisdiccion = s.jurisdiccion
   AND CAST(f.ano AS INTEGER) = CAST(s.ano AS INTEGER)
WHERE CAST(f.ano AS INTEGER) BETWEEN 2017 AND 2026
GROUP BY f.jurisdiccion
ORDER BY total_has_17_26 DESC;