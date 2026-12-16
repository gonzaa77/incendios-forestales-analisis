-- Estacionalidad mensual (excluyendo 2026 incompleto)
SELECT
    mes_numero,
    mes,
    SUM(CAST(NULLIF(cantidad_focos, '\N') AS INTEGER)) AS total_focos
FROM focos_calor_jur_mes
WHERE CAST(ano AS INTEGER) < 2026
GROUP BY mes_numero, mes
ORDER BY total_focos DESC;