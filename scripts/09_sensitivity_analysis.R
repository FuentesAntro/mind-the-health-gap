
# ============================================================
# MIND THE HEALTH GAP
# 09 - Sensitivity analysis
# Fuente: ESdE 2025
# ============================================================

library(survey)
library(ggplot2)
library(splines)

# 1. Recuperar los modelos anteriores
source("scripts/07_logistic_regression.R")

# 2. Formula del modelo principal
main_formula <- unmet_mental_healthcare ~
  income_group + age10 + sex + household_size

# 3. Sensibilidad: mayores de 18 años
design_18 <- subset(
  design_model,
  EDADa >= 18
)

model_18 <- svyglm(
  main_formula,
  design = design_18,
  family = quasibinomial()
)

# 4. Sensibilidad: respuestas directas
# PROXY_0 = 1: responde la persona seleccionada

design_direct <- subset(
  design_model,
  PROXY_0 == 1
)

model_direct <- svyglm(
  main_formula,
  design = design_direct,
  family = quasibinomial()
)

# 5. Sensibilidad: edad no lineal
# Splines naturales con tres grados de libertad

model_spline <- svyglm(
  unmet_mental_healthcare ~
    income_group +
    ns(age10, df = 3) +
    sex +
    household_size,
  design = design_model,
  family = quasibinomial()
)

# 6. Sensibilidad: diseño solo ponderado
# Se conserva la muestra completa antes de seleccionar
# la poblacion analitica.

design_weights <- svydesign(
  ids = ~1,
  weights = ~FACTORADULTO,
  data = design$variables
)

design_weights <- update(
  design_weights,
  income_group = relevel(
    income_group,
    ref = "5"
  ),
  age10 = EDADa / 10,
  sex = factor(SEXOa)
)

design_weights <- subset(
  design_weights,
  !is.na(unmet_mental_healthcare) &
  !is.na(income_group) &
  !is.na(age10) &
  !is.na(sex) &
  !is.na(household_size) &
  household_size > 0
)

stopifnot(
  nrow(design_weights$variables) ==
    nrow(design_model$variables)
)

model_weights <- svyglm(
  main_formula,
  design = design_weights,
  family = quasibinomial()
)

# 7. Funcion para extraer las odds ratios de ingresos
extract_income <- function(model, name) {

  coefficients <- coef(model)
  ci <- confint(model)

  selected <- grepl(
    "^income_group",
    names(coefficients)
  )

  data.frame(
    model = name,
    variable = names(coefficients)[selected],
    odds_ratio = exp(coefficients[selected]),
    ci_lower = exp(ci[selected, 1]),
    ci_upper = exp(ci[selected, 2]),
    sample_size = nobs(model),
    row.names = NULL
  )
}

# 8. Comparacion de modelos
models <- list(
  "Main model" = model2,
  "Age 18+" = model_18,
  "Direct respondents" = model_direct,
  "Non-linear age" = model_spline,
  "Weights only" = model_weights
)

results <- do.call(
  rbind,
  lapply(names(models), function(name) {
    extract_income(models[[name]], name)
  })
)

cat("\n=== ANALISIS DE SENSIBILIDAD ===\n")

print(results, row.names = FALSE)

# 9. Contrastes globales de ingresos
global_tests <- do.call(
  rbind,
  lapply(names(models), function(name) {

    test <- regTermTest(
      models[[name]],
      ~income_group
    )

    data.frame(
      model = name,
      sample_size = nobs(models[[name]]),
      p_value = as.numeric(test$p)
    )
  })
)

cat("\n=== CONTRASTES GLOBALES ===\n")

print(global_tests, row.names = FALSE)

# 10. Exportar resultados
write.csv(
  results,
  "results/sensitivity_results.csv",
  row.names = FALSE
)

write.csv(
  global_tests,
  "results/sensitivity_global_tests.csv",
  row.names = FALSE
)

# 11. Etiquetas de ingresos
labels <- c(
  "income_group1" = "< 1,100 EUR",
  "income_group2" = "1,100 - 1,649 EUR",
  "income_group3" = "1,650 - 2,299 EUR",
  "income_group4" = "2,300 - 3,799 EUR"
)

results$income_label <- factor(
  labels[results$variable],
  levels = unname(labels)
)

results$model <- factor(
  results$model,
  levels = rev(names(models))
)

# 12. Forest plot de sensibilidad
p <- ggplot(
  results,
  aes(
    x = odds_ratio,
    y = model
  )
) +
  geom_vline(
    xintercept = 1,
    linetype = "dashed",
    colour = "grey50"
  ) +
  geom_segment(
    aes(
      x = ci_lower,
      xend = ci_upper,
      yend = model
    ),
    colour = "#28788C",
    linewidth = 0.7
  ) +
  geom_point(
    size = 2.8,
    colour = "#28788C"
  ) +
  facet_wrap(
    ~income_label,
    ncol = 2
  ) +
  scale_x_log10() +
  labs(
    title = "Sensitivity analysis of income inequalities",
    subtitle = "Adjusted odds ratios and approximate 95% CIs",
    x = "Odds ratio (log scale)",
    y = NULL,
    caption = paste(
      "Source: ESdE 2025. Own analysis.",
      "Reference: 3,800 EUR or more."
    )
  ) +
  theme_minimal(base_size = 12) +
  theme(
    plot.title = element_text(face = "bold"),
    strip.text = element_text(face = "bold"),
    panel.grid.minor = element_blank()
  )

print(p)

ggsave(
  "figures/sensitivity_analysis.png",
  plot = p,
  width = 12,
  height = 8,
  dpi = 300
)

cat("\n=== ANALISIS DE SENSIBILIDAD COMPLETADO ===\n")
