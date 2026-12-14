
# ============================================================
# MIND THE HEALTH GAP
# 05 - Prepare data for statistical analysis in R
# ============================================================

from pathlib import Path
import pandas as pd

ROOT = Path(__file__).resolve().parents[1]
PROCESSED = ROOT / "data" / "processed"

df = pd.read_parquet(
    PROCESSED / "integrated_adults.parquet"
)

# Variables necesarias para el análisis estadístico
variables = [
    "CCAA",
    "EDADa",
    "SEXOa",
    "NIVEST",
    "PROXY_0",
    "M4",
    "M5",
    "FACTORADULTO",
    "income_group",
    "household_adults",
    "household_children",
    "household_size",
    "household_stratum",
    "unmet_mental_healthcare"
]

analysis = df[variables].copy()

# Conservar la muestra completa para el diseño muestral
analysis.to_csv(
    PROCESSED / "analysis_r.csv",
    index=False
)

print("\n=== BASE PREPARADA PARA R ===")
print(f"Personas: {len(analysis)}")
print(f"Variables: {len(analysis.columns)}")
print("Archivo guardado: analysis_r.csv")
