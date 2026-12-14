
# ============================================================
# MIND THE HEALTH GAP
# 03 - Household and adult data integration
# Fuente: ESdE 2025 - INE y Ministerio de Sanidad
# Herramientas: Python, Pandas y SQL (DuckDB)
# ============================================================

from pathlib import Path
import pandas as pd
import duckdb

# 1. Rutas del proyecto
ROOT = Path(__file__).resolve().parents[1]
RAW = ROOT / "data" / "raw"
PROCESSED = ROOT / "data" / "processed"
RESULTS = ROOT / "results"

PROCESSED.mkdir(parents=True, exist_ok=True)
RESULTS.mkdir(parents=True, exist_ok=True)

# 2. Importar los microdatos de adultos
adults = pd.read_parquet(
    RAW / "md_ESdEadulto_2025.parquet"
)

# 3. Posiciones verificadas en el diccionario del INE
positions = {
    "CCAA": (0, 2),
    "IDENTHOGAR": (2, 9),
    "ESTRATO": (9, 10),
    "NORDEN": (14, 16),
    "NADULTOS": (16, 18),
    "NMENORES": (18, 20),
    "A7_2a": (23, 25),
    "INGRESOS": (82, 84)
}

# 4. Importar el fichero de hogar de ancho fijo
members = pd.read_fwf(
    RAW / "md_ESdEhogar_2025.txt",
    colspecs=list(positions.values()),
    names=list(positions.keys()),
    dtype=str,
    encoding="ascii",
    keep_default_na=False
)

print("\n=== FICHERO DE HOGAR ===")
print(f"Miembros registrados: {len(members)}")
print(f"Hogares únicos: {members['IDENTHOGAR'].nunique()}")

# 5. Identificadores comunes
keys = ["CCAA", "IDENTHOGAR"]

for table in [adults, members]:
    table["IDENTHOGAR"] = (
        table["IDENTHOGAR"]
        .astype("string")
        .str.strip()
        .str.zfill(7)
    )

    table["CCAA"] = (
        table["CCAA"]
        .astype("string")
        .str.strip()
        .str.zfill(2)
    )

# 6. Comprobar duplicados
assert not members.duplicated(
    subset=keys + ["NORDEN"]
).any(), "Existen miembros duplicados"

assert not adults.duplicated(keys).any(), \
    "Existen adultos duplicados por hogar"

# 7. Comprobar consistencia de las variables del hogar
household_vars = [
    "ESTRATO",
    "NADULTOS",
    "NMENORES",
    "A7_2a",
    "INGRESOS"
]

consistency = (
    members.groupby(keys)[household_vars]
    .nunique(dropna=False)
)

assert (consistency <= 1).all().all(), \
    "Información contradictoria dentro de un hogar"

# 8. Obtener una sola fila por hogar
households = (
    members[keys + household_vars]
    .drop_duplicates()
    .copy()
)

assert not households.duplicated(keys).any()

print(f"Hogares consolidados: {len(households)}")

print("\n=== DISTRIBUCIÓN DE INGRESOS ===")
print(households["INGRESOS"].value_counts().sort_index())

# 9. Crear conexión SQL con DuckDB
con = duckdb.connect()

# Registrar las tablas de Pandas
con.register("adults", adults)
con.register("households", households)

# Leer el archivo SQL
query = (
    ROOT / "sql" / "01_join_adults_households.sql"
).read_text(encoding="utf-8")

# Ejecutar la consulta SQL
integrated = con.execute(query).df()

# Cerrar la conexión
con.close()

# 10. Control de calidad de la integración
print("\n=== INTEGRACIÓN SQL ===")
print(f"Adultos originales: {len(adults)}")
print(f"Registros integrados: {len(integrated)}")

matched = integrated["household_matched"].sum()

print(f"Adultos vinculados: {matched}")
print(f"Adultos sin hogar vinculado: {len(adults) - matched}")

assert len(integrated) == len(adults), \
    "La unión ha modificado el número de registros"

assert matched == len(adults), \
    "Existen adultos sin hogar vinculado"

# 11. Verificar el adulto seleccionado
adult_order = (
    integrated["NORDENa"]
    .astype("string")
    .str.strip()
    .str.zfill(2)
)

household_order = (
    integrated["selected_adult_order"]
    .astype("string")
    .str.strip()
    .str.zfill(2)
)

assert adult_order.eq(household_order).fillna(False).all(), \
    "No coinciden los órdenes de adultos seleccionados"

# 12. Seleccionar población analítica
sample = integrated[
    integrated["unmet_mental_healthcare"].notna()
].copy()

print("\n=== POBLACIÓN ANALÍTICA ===")
print(f"Personas que necesitaron atención: {len(sample)}")
print(f"Ingresos ausentes: {sample['income_group'].isna().sum()}")

# 13. Primer análisis por grupos de ingresos
table = pd.crosstab(
    sample["income_group"],
    sample["unmet_mental_healthcare"]
)

print("\n=== INGRESOS Y ACCESO SANITARIO ===")
print(table)

# 14. Exportar resultados
table.to_csv(
    RESULTS / "income_healthcare_crosstab.csv"
)

integrated.to_parquet(
    PROCESSED / "integrated_adults.parquet",
    index=False
)

print("\n=== INTEGRACIÓN COMPLETADA ===")
print("Base guardada en data/processed/")
print("Resultados guardados en results/")
