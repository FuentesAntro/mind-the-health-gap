
# ============================================================
# MIND THE HEALTH GAP
# 04 - Socioeconomic inequalities in mental healthcare
# Fuente: ESdE 2025 - INE y Ministerio de Sanidad
# ============================================================

from pathlib import Path
import pandas as pd
import matplotlib.pyplot as plt

# 1. Rutas del proyecto
ROOT = Path(__file__).resolve().parents[1]
PROCESSED = ROOT / "data" / "processed"
RESULTS = ROOT / "results"
FIGURES = ROOT / "figures"

RESULTS.mkdir(exist_ok=True)
FIGURES.mkdir(exist_ok=True)

# 2. Importar la base integrada
df = pd.read_parquet(
    PROCESSED / "integrated_adults.parquet"
)

# 3. Seleccionar la población analítica
sample = df[
    df["unmet_mental_healthcare"].notna()
].copy()

# Comprobar valores ausentes de ingresos
print("\n=== VALORES AUSENTES ===")
print(f"Muestra inicial: {len(sample)}")
print(f"Ingresos ausentes: {sample['income_group'].isna().sum()}")

# Seleccionar personas con ingresos conocidos
sample = sample.dropna(subset=["income_group"]).copy()
sample["income_group"] = sample["income_group"].astype(int)

print(f"Muestra con ingresos conocidos: {len(sample)}")

# 4. Etiquetas de ingresos
labels = {
    1: "< 1.100 €",
    2: "1.100 - 1.649 €",
    3: "1.650 - 2.299 €",
    4: "2.300 - 3.799 €",
    5: "3.800 € o más"
}

# 5. Calcular proporciones por grupo
rows = []

for income, group in sample.groupby("income_group"):

    outcome = group["unmet_mental_healthcare"]
    weights = group["FACTORADULTO"]

    unweighted = outcome.mean() * 100

    weighted = (
        (outcome * weights).sum()
        / weights.sum()
    ) * 100

    rows.append({
        "income_group": income,
        "income_label": labels[income],
        "sample_size": len(group),
        "unmet_cases": int(outcome.sum()),
        "unweighted_pct": unweighted,
        "weighted_pct": weighted
    })

summary = pd.DataFrame(rows)

print("\n=== DESIGUALDADES POR INGRESOS ===")
print(summary.round(2).to_string(index=False))

# 6. Diferencias entre grupos extremos
lowest = summary.loc[
    summary["income_group"] == 1, "weighted_pct"
].iloc[0]

highest = summary.loc[
    summary["income_group"] == 5, "weighted_pct"
].iloc[0]

difference = lowest - highest

print("\n=== DESIGUALDAD ECONÓMICA ===")
print(f"Menores ingresos: {lowest:.2f}%")
print(f"Mayores ingresos: {highest:.2f}%")
print(f"Diferencia absoluta: {difference:.2f} pp")

if highest > 0:
    ratio = lowest / highest
    print(f"Razón de proporciones: {ratio:.2f}")

# 7. Exportar resultados
summary.to_csv(
    RESULTS / "income_inequalities.csv",
    index=False
)

# 8. Visualización científica
fig, ax = plt.subplots(figsize=(11, 6))

bars = ax.bar(
    summary["income_label"],
    summary["weighted_pct"],
    color="#28788C",
    width=0.65
)

ax.bar_label(
    bars,
    fmt="%.1f%%",
    padding=4,
    fontsize=11
)

ax.set_title(
    "Unmet mental healthcare needs by household income",
    fontsize=15,
    fontweight="bold",
    pad=18
)

ax.set_xlabel("Monthly net household income")
ax.set_ylabel("Survey-weighted percentage (%)")

ax.set_ylim(
    0,
    summary["weighted_pct"].max() * 1.25
)

ax.spines["top"].set_visible(False)
ax.spines["right"].set_visible(False)

ax.grid(axis="y", alpha=0.2)
ax.set_axisbelow(True)

fig.text(
    0.01,
    0.02,
    "Source: ESdE 2025 (INE and Ministry of Health). "
    f"Own analysis. n = {len(sample):,}. "
    "Weighted, unadjusted estimates.",
    fontsize=8,
    color="#555555"
)

plt.tight_layout(rect=[0, 0.06, 1, 1])

fig.savefig(
    FIGURES / "income_inequalities.png",
    dpi=300,
    bbox_inches="tight"
)

fig.savefig(
    FIGURES / "income_inequalities.svg",
    bbox_inches="tight"
)

plt.close(fig)

print("\n=== ANÁLISIS COMPLETADO ===")
print("Tabla guardada en results/")
print("Figuras guardadas en figures/")
