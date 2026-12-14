
# ============================================================
# MIND THE HEALTH GAP
# 07 - Survey-weighted logistic regression
# ============================================================

library(survey)

# 1. Recuperar el diseño muestral anterior
source("scripts/06_survey_estimates.R")

# 2. Preparar las variables
design_model <- update(
  design_income,
  income_group = relevel(
    income_group,
    ref = "5"
  ),
  age10 = EDADa / 10,
  sex = factor(SEXOa)
)

# 3. Utilizar la misma muestra en ambos modelos
design_model <- subset(
  design_model,
  !is.na(age10) &
  !is.na(sex) &
  !is.na(household_size) &
  household_size > 0
)

cat("\n=== MUESTRA PARA LOS MODELOS ===\n")

print(nrow(design_model$variables))

cat("\n=== DISTRIBUCION POR SEXO ===\n")

print(table(design_model$variables$sex))

# 4. Modelo 1
# Ajuste demográfico

model1 <- svyglm(
  unmet_mental_healthcare ~
    income_group + age10 + sex,
  design = design_model,
  family = quasibinomial()
)

# 5. Modelo 2
# Ajuste adicional por tamaño del hogar

model2 <- svyglm(
  unmet_mental_healthcare ~
    income_group + age10 + sex +
    household_size,
  design = design_model,
  family = quasibinomial()
)

# 6. Resultados de los modelos

cat("\n=== MODELO 1 ===\n")
print(summary(model1))

cat("\n=== MODELO 2 ===\n")
print(summary(model2))

# 7. Contraste global de los ingresos

cat("\n=== CONTRASTE GLOBAL DE INGRESOS ===\n")

print(regTermTest(model1, ~income_group))
print(regTermTest(model2, ~income_group))

# 8. Función para obtener odds ratios

extract_or <- function(model, model_name) {

  ci <- confint(model)

  data.frame(
    model = model_name,
    variable = names(coef(model)),
    odds_ratio = exp(coef(model)),
    ci_lower = exp(ci[, 1]),
    ci_upper = exp(ci[, 2]),
    row.names = NULL
  )
}

# 9. Tabla conjunta

results <- rbind(
  extract_or(model1, "Model 1"),
  extract_or(model2, "Model 2")
)

cat("\n=== ODDS RATIOS ===\n")

print(results)

# 10. Exportar resultados

write.csv(
  results,
  "results/logistic_regression_results.csv",
  row.names = FALSE
)

cat("\n=== REGRESION COMPLETADA ===\n")
