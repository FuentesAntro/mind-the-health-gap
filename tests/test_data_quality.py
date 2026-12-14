
# ============================================================
# MIND THE HEALTH GAP
# Automated data quality and reproducibility tests
# ============================================================

from pathlib import Path
import pandas as pd
import numpy as np
import pytest

ROOT = Path(__file__).resolve().parents[1]
RAW = ROOT / "data" / "raw"
PROCESSED = ROOT / "data" / "processed"
RESULTS = ROOT / "results"


@pytest.fixture(scope="module")
def data():
    return pd.read_parquet(
        PROCESSED / "integrated_adults.parquet"
    )


@pytest.fixture(scope="module")
def sample(data):
    return data[
        data["unmet_mental_healthcare"].notna()
    ].copy()


# 1. Tamaño de la base integrada
def test_sample_size(data):
    assert len(data) == 21641


# 2. Identificadores únicos
def test_unique_identifiers(data):
    assert not data.duplicated(
        ["CCAA", "IDENTHOGAR", "NORDENa"]
    ).any()


# 3. Integración completa de hogares
def test_household_matching(data):
    assert data["household_matched"].eq(1).all()


# 4. Pesos muestrales válidos
def test_valid_weights(data):
    weights = data["FACTORADULTO"]

    assert weights.notna().all()
    assert np.isfinite(weights).all()
    assert (weights > 0).all()


# 5. Codificación de ingresos
def test_income_categories(data):
    valid = data["income_group"].dropna()

    assert valid.isin([1, 2, 3, 4, 5]).all()


# 6. Variable dependiente binaria
def test_binary_outcome(data):
    valid = data[
        "unmet_mental_healthcare"
    ].dropna()

    assert valid.isin([0, 1]).all()

    m4 = pd.to_numeric(data["M4"])

    expected = m4.map({1: 0, 2: 1})

    np.testing.assert_allclose(
        data["unmet_mental_healthcare"].to_numpy(
            dtype=float, na_value=np.nan
        ),
        expected.to_numpy(
            dtype=float, na_value=np.nan
        ),
        equal_nan=True
    )


# 7. Población analítica
def test_analytical_population(sample):
    assert len(sample) == 3248

    assert (
        sample["unmet_mental_healthcare"].sum()
        == 788
    )


# 8. Casos completos
def test_complete_cases(sample):
    complete = sample.dropna(
        subset=["income_group"]
    )

    assert len(complete) == 3215

    assert (
        complete["unmet_mental_healthcare"].sum()
        == 782
    )


# 9. Estimación ponderada general
def test_weighted_prevalence(sample):
    prevalence = np.average(
        sample["unmet_mental_healthcare"],
        weights=sample["FACTORADULTO"]
    ) * 100

    assert prevalence == pytest.approx(
        24.39486, abs=0.0001
    )


# 10. Consistencia entre Python y R
def test_python_r_consistency():
    python_results = pd.read_csv(
        RESULTS / "income_inequalities.csv"
    )

    r_results = pd.read_csv(
        RESULTS / "survey_income_estimates.csv"
    )

    comparison = python_results.merge(
        r_results,
        on="income_group",
        validate="one_to_one"
    )

    assert len(comparison) == 5

    np.testing.assert_allclose(
        comparison["weighted_pct"],
        comparison["prevalence_pct"],
        rtol=0,
        atol=0.0001
    )
