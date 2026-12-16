-- Evolución anual y corte de 2026
SELECT
    CAST(ano AS INTEGER) AS ano,
    SUM(CAST(NULLIF(cantidad_focos, '\N') AS INTEGER)) AS total_focos,
    CASE
        WHEN CAST(ano AS INTEGER) = 2026 THEN 'Parcial (hasta feb 2026)'
        ELSE 'Completo'
    END AS estado_periodo
FROM focos_calor_jur_anio
GROUP BY CAST(ano AS INTEGER)
ORDER BY ano;