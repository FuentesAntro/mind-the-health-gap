
# ============================================================
# MIND THE HEALTH GAP
# 06 - Survey-weighted prevalence estimates
# ============================================================

library(survey)
library(dplyr)

# 1. Importar los datos
df <- read.csv(
  "data/processed/analysis_r.csv"
)

# 2. Comprobar los pesos
stopifnot(
  all(is.finite(df$FACTORADULTO)),
  all(df$FACTORADULTO > 0)
)

# 3. Construir estratos territoriales
df$stratum <- interaction(
  df$CCAA,
  df$household_stratum,
  drop = TRUE
)

stopifnot(!anyNA(df$stratum))

df$income_group <- factor(
  df$income_group,
  levels = 1:5
)

# 4. Diseño muestral aproximado
# No disponemos de identificadores de sección censal.

options(survey.lonely.psu = "adjust")

design <- svydesign(
  ids = ~1,
  strata = ~stratum,
  weights = ~FACTORADULTO,
  data = df
)

# 5. Población que necesitó atención mental
design_eligible <- subset(
  design,
  !is.na(unmet_mental_healthcare)
)

# 6. Estimación general
overall <- svymean(
  ~unmet_mental_healthcare,
  design_eligible
)

cat("\n=== ESTIMACIÓN GENERAL (%) ===\n")

print(coef(overall) * 100)

cat("\n=== INTERVALO DE CONFIANZA 95% ===\n")

print(confint(overall) * 100)

# 7. Población con ingresos conocidos
design_income <- subset(
  design_eligible,
  !is.na(income_group)
)

# 8. Estimaciones por ingresos
income_results <- svyby(
  ~unmet_mental_healthcare,
  ~income_group,
  design_income,
  svymean,
  vartype = c("se", "ci")
)

cat("\n=== ESTIMACIONES POR INGRESOS ===\n")

print(income_results)

# 9. Exportar resultados en porcentajes
results <- data.frame(
  income_group = income_results$income_group,
  prevalence_pct =
    income_results$unmet_mental_healthcare * 100,
  se_pct = income_results$se * 100,
  ci_lower_pct = income_results$ci_l * 100,
  ci_upper_pct = income_results$ci_u * 100
)

write.csv(
  results,
  "results/survey_income_estimates.csv",
  row.names = FALSE
)

print(results)

cat("\nAnálisis completado.\n")
