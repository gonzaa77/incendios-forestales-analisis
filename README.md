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
- Focos de calor por jurisdicción y mes: *(completar rango exacto del archivo)*
- Focos de calor por provincia y año: *(completar rango exacto del archivo)*
- Superficie afectada por jurisdicción: *(completar rango exacto del archivo)*
- Incendios reportados por región: *(completar rango exacto del archivo)*

## Estructura del proyecto
- `data/raw/`: archivos originales sin modificar.
- `data/processed/`: datos limpios y estandarizados.
- `python/`: scripts o notebooks de limpieza y análisis.
- `sql/`: consultas y modelos analíticos.
- `powerbi/`: reportes y tableros.

## Limpieza y preparación de datos (Excel)

Para este proyecto se eligió **Excel** como herramienta principal de limpieza debido al volumen acotado de las tablas y a la facilidad para auditar visualmente los cambios. Los archivos originales se conservan sin modificar en `data/raw/` y las versiones depuradas se guardan en `data/processed/`.

### Problemas encontrados y cómo se resolvieron
- **Filas vacías intercaladas:** se eliminaron las filas en blanco entre registros en todas las tablas para dejar una estructura tabular continua.
- **Filas `Total` / `TOTAL` dentro de la tabla:** se retiraron de las tablas de datos para evitar sumar totales dos veces en etapas posteriores; los totales se calculan de forma dinámica en SQL o mediante medidas en Power BI.
- **Valores `"s/d"` y celdas vacías:** se estandarizaron como valores faltantes / vacíos (sin convertirlos en `0`) para no confundir "sin dato reportado" con "cero", asegurando que las columnas numéricas queden en formato numérico.
- **Formato de años y meses:** se revisó la estructura en columnas de años (`2015–2026` y `2017–2026` según la tabla) y meses (`enero` a `diciembre`), normalizando encabezados y nombres de jurisdicciones/regiones.