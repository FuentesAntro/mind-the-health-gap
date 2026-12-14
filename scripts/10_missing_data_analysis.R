
# ============================================================
# MIND THE HEALTH GAP
# 10 - Missing data and non-response analysis
# Fuente: ESdE 2025
# ============================================================

library(survey)
library(dplyr)

# 1. Recuperar el diseño muestral
source("scripts/06_survey_estimates.R")

# 2. Comprobar códigos de respuesta
stopifnot(
  all(is.na(df$M4) | df$M4 %in% c(1, 2, 3, 9))
)

# 3. Indicadores de información ausente
design_missing <- update(
  design,
  m4_missing = as.integer(
    is.na(M4) | M4 == 9
  ),
  income_missing = as.integer(
    is.na(income_group)
  )
)

# 4. Resumen general
cat("\n=== FALTA DE RESPUESTA GENERAL ===\n")

missing_summary <- data.frame(
  variable = c("M4", "Household income"),
  missing_n = c(
    sum(is.na(df$M4) | df$M4 == 9),
    sum(is.na(df$income_group))
  ),
  total_n = nrow(df)
)

missing_summary$missing_pct <-
  missing_summary$missing_n /
  missing_summary$total_n * 100

print(missing_summary)

# 5. Falta de respuesta en M4 según ingresos
design_known_income <- subset(
  design_missing,
  !is.na(income_group)
)

missing_by_income <- svyby(
  ~m4_missing,
  ~income_group,
  design_known_income,
  svymean,
  vartype = c("se", "ci")
)

cat("\n=== NO RESPUESTA EN M4 POR INGRESOS ===\n")

print(missing_by_income)

# 6. Falta de respuesta en M4 según sexo
missing_by_sex <- svyby(
  ~m4_missing,
  ~SEXOa,
  subset(design_missing, SEXOa %in% c(1, 2)),
  svymean,
  vartype = c("se", "ci")
)

cat("\n=== NO RESPUESTA EN M4 POR SEXO ===\n")

print(missing_by_sex)

# 7. Población que necesitó atención
eligible_missing <- subset(
  design_missing,
  !is.na(unmet_mental_healthcare)
)

# 8. Ingresos ausentes según acceso sanitario
missing_income_by_outcome <- svyby(
  ~income_missing,
  ~unmet_mental_healthcare,
  eligible_missing,
  svymean,
  vartype = c("se", "ci")
)

cat("\n=== INGRESOS AUSENTES SEGUN RESULTADO ===\n")

print(missing_income_by_outcome)

# 9. Comparar personas con y sin ingresos conocidos
comparison <- eligible_missing$variables %>%
  mutate(
    income_status = ifelse(
      is.na(income_group),
      "Missing income",
      "Known income"
    )
  ) %>%
  group_by(income_status) %>%
  summarise(
    sample_size = n(),
    mean_age = mean(EDADa, na.rm = TRUE),
    female_pct = mean(SEXOa == 2, na.rm = TRUE) * 100,
    unmet_cases = sum(unmet_mental_healthcare),
    unmet_pct = mean(unmet_mental_healthcare) * 100,
    .groups = "drop"
  )

cat("\n=== COMPARACION DE CASOS COMPLETOS Y AUSENTES ===\n")

print(comparison)

# 10. Escenarios extremos de no respuesta en M4
# Estos escenarios no son imputaciones reales.

w <- df$FACTORADULTO

known_need <- df$M4 %in% c(1, 2)
known_unmet <- df$M4 %in% c(2)
missing_m4 <- is.na(df$M4) | df$M4 == 9

weight_need <- sum(w[known_need])
weight_unmet <- sum(w[known_unmet])
weight_missing <- sum(w[missing_m4])

observed <- weight_unmet / weight_need

# Escenario inferior:
# todos los no respondientes necesitaron
# atención y la recibieron.

lower_bound <- weight_unmet /
  (weight_need + weight_missing)

# Escenario superior:
# todos los no respondientes necesitaron
# atención y no la recibieron completamente.

upper_bound <- (weight_unmet + weight_missing) /
  (weight_need + weight_missing)

bounds <- data.frame(
  scenario = c(
    "Observed estimate",
    "Extreme lower bound",
    "Extreme upper bound"
  ),
  prevalence_pct = c(
    observed,
    lower_bound,
    upper_bound
  ) * 100
)

cat("\n=== ESCENARIOS EXTREMOS DE NO RESPUESTA ===\n")

print(bounds)

# 11. Exportar resultados
write.csv(
  missing_summary,
  "results/missing_data_summary.csv",
  row.names = FALSE
)

write.csv(
  missing_by_income,
  "results/missing_m4_by_income.csv",
  row.names = FALSE
)

write.csv(
  missing_by_sex,
  "results/missing_m4_by_sex.csv",
  row.names = FALSE
)

write.csv(
  missing_income_by_outcome,
  "results/missing_income_by_outcome.csv",
  row.names = FALSE
)

write.csv(
  comparison,
  "results/missing_income_comparison.csv",
  row.names = FALSE
)

write.csv(
  bounds,
  "results/missing_data_bounds.csv",
  row.names = FALSE
)

cat("\n=== ANALISIS DE DATOS AUSENTES COMPLETADO ===\n")

# 12. Intervalos de confianza para proporciones pequeñas

missing_income_ci <- do.call(
  rbind,
  lapply(c(0, 1), function(g) {

    subgroup <- subset(
      eligible_missing,
      unmet_mental_healthcare == g
    )

    estimate <- svyciprop(
      ~income_missing,
      subgroup,
      method = "logit"
    )

    ci <- confint(estimate)

    data.frame(
      unmet_mental_healthcare = g,
      missing_pct = as.numeric(coef(estimate)) * 100,
      ci_lower_pct = ci[1] * 100,
      ci_upper_pct = ci[2] * 100
    )
  })
)

print(missing_income_ci)

write.csv(
  missing_income_ci,
  "results/missing_income_ci_corrected.csv",
  row.names = FALSE
)
