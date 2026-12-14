
# ============================================================
# MIND THE HEALTH GAP
# 02 - Weighted descriptive analysis
# ============================================================

from pathlib import Path
import pandas as pd

ROOT = Path(__file__).resolve().parents[1]
RAW = ROOT / "data" / "raw"
RESULTS = ROOT / "results"

RESULTS.mkdir(exist_ok=True)

# Importar datos
df = pd.read_parquet(
    RAW / "md_ESdEadulto_2025.parquet"
)

# Preparar variables
df["M4"] = pd.to_numeric(df["M4"], errors="coerce")
df["weight"] = df["FACTORADULTO"]

# Comprobar los pesos
assert df["weight"].notna().all()
assert (df["weight"] > 0).all()

# Seleccionar personas que necesitaron atención
sample = df[df["M4"].isin([1, 2])].copy()

# Crear la variable dependiente binaria
sample["unmet_mental_healthcare"] = (
    sample["M4"] == 2
).astype(int)

# Porcentaje sin ponderar
unweighted = sample["unmet_mental_healthcare"].mean() * 100

# Porcentaje ponderado
weighted = (
    (sample["unmet_mental_healthcare"] * sample["weight"]).sum()
    / sample["weight"].sum()
) * 100

print("\n=== ANÁLISIS EPIDEMIOLÓGICO ===")
print(f"Muestra analítica: {len(sample)}")
print(f"Porcentaje sin ponderar: {unweighted:.2f}%")
print(f"Porcentaje ponderado: {weighted:.2f}%")

# Barreras de acceso ponderadas
unmet = sample[
    sample["unmet_mental_healthcare"] == 1
]

barriers = unmet.groupby(
    "M5", dropna=False
).agg(
    frequency=("M5", "size"),
    weighted_frequency=("weight", "sum")
)

barriers["weighted_pct"] = (
    barriers["weighted_frequency"]
    / barriers["weighted_frequency"].sum()
) * 100

barriers = barriers.sort_values(
    "weighted_pct", ascending=False
)

print("\n=== BARRERAS PONDERADAS ===")
print(barriers.round(2))

barriers.to_csv(
    RESULTS / "weighted_barriers.csv"
)

# Exportar comparación
summary = pd.DataFrame({
    "indicator": ["unmet_mental_healthcare"],
    "sample_size": [len(sample)],
    "unweighted_pct": [unweighted],
    "weighted_pct": [weighted]
})

summary.to_csv(
    RESULTS / "weighted_summary.csv",
    index=False
)

print("\nAnálisis completado.")
