# Análisis de Incendios Forestales (2015–2026)

## Objetivo
Analizar la evolución espacial, temporal y estacional de los focos de calor, los incendios reportados y la superficie afectada (con ventana común 2017–2026 y serie extendida 2015–2026 donde esté disponible) para identificar zonas críticas y patrones clave.

## Preguntas clave
1. ¿En qué meses se concentran más focos de calor y cómo varía por jurisdicción?
2. ¿Qué provincias o regiones concentran más focos de calor e incendios reportados?
3. ¿Cómo evolucionan los incendios reportados y la superficie afectada en el período y en años clave?
4. ¿Coinciden las zonas con más eventos con las de mayor superficie afectada?
5. ¿Qué diferencias o precauciones surgen al comparar la serie 2015–2026 con la ventana común 2017–2026?

## Fuentes y cobertura temporal
- Focos de calor por jurisdicción y mes: `focos_calor_jur_mes` (2015–2026, con corte en febrero de 2026)
- Focos de calor por provincia y año: `focos_calor_jur_anio` (2015–2026)
- Superficie afectada por jurisdicción: `superf_afectada` (2017–2026)
- Incendios reportados por región: `cant_incendios_region` (2017–2026)

## Estructura del proyecto
- `data/raw/`: archivos originales sin modificar.
- `data/processed/`: datos limpios y estandarizados en formato largo (`csv`) listos para SQLite y Power BI.
- `python/`: scripts o notebooks de limpieza y análisis.
- `sql/`: consultas y modelos analíticos (SQLite).
- `powerbi/`: reportes y tableros.

## Limpieza y preparación de datos

Para este proyecto se eligió **Excel** como herramienta principal de limpieza y auditoría debido al volumen acotado de las tablas y a la facilidad para revisar visualmente los cambios. Los archivos originales se conservan sin modificar en `data/raw/` y las versiones depuradas se guardan en `data/processed/`.

Posteriormente, para mayor comodidad al escribir consultas en **SQLite** (evitando `UNION ALL` repetitivos sobre columnas anchas de años o meses) y facilitar el modelado en **Power BI**, los archivos en `data/processed/` se estandarizaron a **formato largo** (`jurisdiccion` / `region`, `ano`, mes cuando aplica y métrica correspondiente), manteniendo los valores faltantes o fuera del corte temporal como vacíos / `\N` (nulos) en lugar de convertirlos en `0`.

### Problemas encontrados y cómo se resolvieron
- **Filas vacías intercaladas:** se eliminaron las filas en blanco entre registros en todas las tablas para dejar una estructura tabular continua.
- **Inconsistencias en la columna `total` (`focos_calor_jur_mes`):** se detectó que algunos totales anuales precalculados no coincidían con la suma de sus 12 meses. Se recalculó la columna `total` a partir de la suma mensual sin alterar ninguno de los valores mensuales originales.
- **Filas `Total` / `TOTAL` dentro de las tablas:** se retiraron de las tablas generales para evitar sumar totales dos veces en etapas posteriores, dejando el cálculo dinámico para SQL o Power BI.
- **Variantes en nombres de jurisdicciones (`focos_calor_jur_mes`):** se estandarizaron nombres inconsistentes para asegurar cruces limpios entre tablas:
  - `RíoNegro` → `Río Negro`
  - `Stgo. del Estero` → `Santiago del Estero`
  - `T. del Fuego` → `Tierra del Fuego`
- **Corte temporal en 2026 (`focos_calor_jur_mes`):** los registros de 2026 llegan hasta febrero; los meses de marzo a diciembre figuran sin datos. Se dejaron como celdas vacías (sin rellenar con `0`) para reflejar que aún no existen registros para esos meses y evitar distorsionar promedios o tendencias.
- **Valores `"s/d"` y celdas vacías:** se estandarizaron como valores faltantes / vacíos (sin convertirlos en `0`) para no confundir "sin dato reportado" con "cero", asegurando que las columnas numéricas queden en formato numérico.
- **Dato faltante en Jujuy 2016 (`focos_calor_jur_anio`):** el valor faltante de Jujuy en 2016 se completó con **1.123** focos a partir de la suma de los doce meses correspondientes de 2016 en `focos_calor_jur_mes`.
- **Valores numéricos almacenados como texto (`superf_afectada`):** se convirtieron **190** valores numéricos a formato numérico real para habilitar cálculos y análisis estadísticos, manteniendo como dato faltante/vacío los casos sin dato (`s/d` / `\N`) sin convertirlos en `0`.
- **Discrepancia en focos de calor de 2022 (`focos_calor_jur_mes` vs. `focos_calor_jur_anio`):** se detectó una diferencia relevante entre la suma de los registros mensuales y el total reportado en la tabla anual para 2022:

| Indicador | Valor |
| :--- | ---: |
| Suma de los registros mensuales (2022) | 287.685 |
| Total de la tabla anual (2022) | 206.321 |
| Diferencia absoluta | 81.364 |
| Diferencia porcentual | 39,44 % |

  *Decisión adoptada:* se conservó la tabla mensual (`focos_calor_jur_mes`), se utilizó su sumatoria mensual para obtener el total anual de 2022 y se reemplazó el valor de 2022 en `focos_calor_jur_anio` por ese monto consolidado.