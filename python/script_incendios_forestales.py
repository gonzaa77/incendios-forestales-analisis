from pathlib import Path
import sqlite3
import numpy as np
import pandas as pd

BASE_DIR = Path(__file__).resolve().parent.parent
PROCESSED_DIR = BASE_DIR / "data" / "processed"
DB_PATH = BASE_DIR / "incendios_forestales.db"

if DB_PATH.exists():
    DB_PATH.unlink()

conn = sqlite3.connect(DB_PATH)

# 1. cant_incendios_region
cr = pd.read_csv(PROCESSED_DIR / "cant_incendios_region.csv")
cr["ano"] = pd.to_numeric(cr["ano"], errors="coerce").astype("Int64")
cr["cantidad_incendios"] = pd.to_numeric(
    cr["cantidad_incendios"].replace(r"^\s*\\N\s*$", np.nan, regex=True),
    errors="coerce",
).astype("Int64")
cr.to_sql("cant_incendios_region", conn, index=False)

# 2. focos_calor_jur_anio
fa = pd.read_csv(PROCESSED_DIR / "focos_calor_jur_anio.csv")
fa["ano"] = pd.to_numeric(fa["ano"], errors="coerce").astype("Int64")
fa["cantidad_focos"] = pd.to_numeric(
    fa["cantidad_focos"].replace(r"^\s*\\N\s*$", np.nan, regex=True),
    errors="coerce",
).astype("Int64")
fa.to_sql("focos_calor_jur_anio", conn, index=False)

# 3. focos_calor_jur_mes
fm = pd.read_csv(PROCESSED_DIR / "focos_calor_jur_mes.csv")
fm["ano"] = pd.to_numeric(fm["ano"], errors="coerce").astype("Int64")
fm["mes_numero"] = pd.to_numeric(fm["mes_numero"], errors="coerce").astype("Int64")
fm["cantidad_focos"] = pd.to_numeric(
    fm["cantidad_focos"].replace(r"^\s*\\N\s*$", np.nan, regex=True),
    errors="coerce",
).astype("Int64")
fm.to_sql("focos_calor_jur_mes", conn, index=False)

# 4. superf_afectada
sup = pd.read_csv(PROCESSED_DIR / "superf_afectada.csv")
sup["ano"] = pd.to_numeric(sup["ano"], errors="coerce").astype("Int64")
sup["hectareas"] = pd.to_numeric(
    sup["hectareas"].replace(r"^\s*\\N\s*$", np.nan, regex=True),
    errors="coerce",
)
sup.to_sql("superf_afectada", conn, index=False)

conn.commit()
conn.close()
print(f"Base creada en: {DB_PATH}")