
# ============================================================
# MIND THE HEALTH GAP
# 01 - Data Quality Assessment
# Fuente: Encuesta de Salud de España 2025
# INE y Ministerio de Sanidad
# ============================================================

from pathlib import Path
import pandas as pd

# 1. Rutas del proyecto
ROOT = Path(__file__).resolve().parents[1]
RAW = ROOT / "data" / "raw"
RESULTS = ROOT / "results"

RESULTS.mkdir(parents=True, exist_ok=True)

# 2. Importación de los microdatos
df = pd.read_parquet(
    RAW / "md_ESdEadulto_2025.parquet"
)

# 3. Dimensiones de la base de datos
print("\n=== DIMENSIONES ===")
print(f"Personas: {df.shape[0]}")
print(f"Variables: {df.shape[1]}")

# 4. Control de calidad
print("\n=== CALIDAD DE LOS DATOS ===")
print(f"Duplicados exactos: {df.duplicated().sum()}")
print(f"Valores nulos: {df.isna().sum().sum()}")

# 5. Identificadores
print("\n=== IDENTIFICADORES ===")
print(f"Hogares únicos: {df['IDENTHOGAR'].nunique()}")

print(
    "Identificadores duplicados:",
    df.duplicated(
        subset=["IDENTHOGAR", "NORDENa"]
    ).sum()
)

# 6. Variables principales
variables = [
    "IDENTHOGAR",
    "NORDENa",
    "EDADa",
    "SEXOa",
    "NIVEST",
    "CCAA",
    "PROXY_0",
    "M4",
    "M5",
    "FACTORADULTO"
]

print("\n=== TIPOS DE VARIABLES ===")
print(df[variables].dtypes)

# 7. Necesidades de atención mental
m4 = pd.to_numeric(df["M4"], errors="coerce")

print("\n=== DISTRIBUCIÓN DE M4 ===")
print(m4.value_counts(dropna=False))

# 8. Población analítica
eligible = m4.isin([1, 2])
unmet = m4.eq(2)

n_eligible = eligible.sum()
n_unmet = unmet.sum()

print("\n=== POBLACIÓN ANALÍTICA ===")
print(f"Necesitaron atención: {n_eligible}")
print(f"Necesidades no satisfechas: {n_unmet}")

if n_eligible > 0:
    percentage = n_unmet / n_eligible * 100
    print(f"Porcentaje sin ponderar: {percentage:.2f}%")

# 9. Barreras de acceso
print("\n=== MOTIVOS DE FALTA DE ATENCIÓN ===")

barriers = df.loc[
    unmet, "M5"
].value_counts(dropna=False)

print(barriers)

barriers.to_csv(
    RESULTS / "mental_healthcare_barriers.csv",
    header=["frequency"]
)

# 10. Auditoría de los pesos muestrales
weights = pd.to_numeric(
    df["FACTORADULTO"], errors="coerce"
)

print("\n=== PESOS MUESTRALES ===")
print(weights.describe())
print(f"Pesos nulos: {weights.isna().sum()}")
print(f"Pesos no positivos: {(weights <= 0).sum()}")

# 11. Informe de calidad por variable
audit = pd.DataFrame({
    "variable": df.columns,
    "dtype": df.dtypes.astype(str).values,
    "missing_n": df.isna().sum().values,
    "missing_pct": (
        df.isna().mean() * 100
    ).round(2).values,
    "unique_values": df.nunique().values
})

audit.to_csv(
    RESULTS / "data_quality_audit.csv",
    index=False
)

print("\n=== AUDITORÍA COMPLETADA ===")
print("Informes guardados en results/")
