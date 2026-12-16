# Consultas SQL (SQLite)

Este directorio contiene las consultas analíticas del proyecto ejecutadas sobre **SQLite** a partir de los archivos limpios en formato largo ubicados en `data/processed/`.

## 1. Base de datos lista para usar
La base de datos SQLite ya está generada y disponible en esta carpeta (`sql/incendios_forestales`), por lo que no hace falta crearla desde cero ni levantar un servidor. Solo tienes que conectar tu cliente eligiendo **SQLite** (por ejemplo, en DBeaver u otra herramienta compatible) y abrir el archivo de base de datos para ver las tablas y ejecutar las consultas.

Además, en la carpeta `python/` se encuentra el script utilizado para generar la base de datos a partir de los archivos CSV limpios en `data/processed/`, lo que permite auditar o reproducir el proceso cuando se desee.

## 2. Ejecutar las consultas
- **Con DBeaver (u otro cliente SQLite):** crea una conexión nueva seleccionando **SQLite**, apunta al archivo `sql/incendios_forestales` y ejecuta los scripts `.sql` de esta carpeta.