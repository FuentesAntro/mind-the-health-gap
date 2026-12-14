
# ============================================================
# MIND THE HEALTH GAP
# 08 - Adjusted probabilities and marginal contrasts
# ============================================================

library(survey)
library(ggplot2)

# 1. Recuperar los modelos anteriores
source("scripts/07_logistic_regression.R")

# 2. Validar las covariables
stopifnot(
  all(design_model$variables$EDADa >= 15),
  all(design_model$variables$EDADa <= 120),
  all(design_model$variables$SEXOa %in% c(1, 2)),
  all(design_model$variables$household_size >= 1),
  all(design_model$variables$household_size <= 30)
)

# 3. Modelo de ajuste
# svypredmeans incorpora posteriormente income_group

adjustment_model <- svyglm(
  unmet_mental_healthcare ~
    age10 + sex + household_size,
  design = design_model,
  family = quasibinomial()
)

# 4. Probabilidades marginales ajustadas
margins <- svypredmeans(
  adjustment_model,
  ~income_group
)

cat("\n=== PROBABILIDADES AJUSTADAS ===\n")

print(margins)

# 5. Intervalos de confianza
ci <- confint(margins)

results <- data.frame(
  income_group = names(coef(margins)),
  adjusted_pct = as.numeric(coef(margins)) * 100,
  ci_lower = ci[, 1] * 100,
  ci_upper = ci[, 2] * 100,
  row.names = NULL
)

results <- results[
  order(as.numeric(results$income_group)),
]

print(results)

# 6. Diferencias ajustadas respecto al grupo 5
contrasts <- svycontrast(
  margins,
  list(
    group1_vs_5 = quote(`1` - `5`),
    group2_vs_5 = quote(`2` - `5`),
    group3_vs_5 = quote(`3` - `5`),
    group4_vs_5 = quote(`4` - `5`)
  )
)

contrast_ci <- confint(contrasts)

differences <- data.frame(
  comparison = names(coef(contrasts)),
  difference_pp = as.numeric(coef(contrasts)) * 100,
  ci_lower = contrast_ci[, 1] * 100,
  ci_upper = contrast_ci[, 2] * 100,
  row.names = NULL
)

cat("\n=== DIFERENCIAS AJUSTADAS ===\n")

print(differences)

# 7. Exportar resultados
write.csv(
  results,
  "results/adjusted_probabilities.csv",
  row.names = FALSE
)

write.csv(
  differences,
  "results/marginal_contrasts.csv",
  row.names = FALSE
)

# 8. Etiquetas
labels <- c(
  "1" = "< 1,100 EUR",
  "2" = "1,100 - 1,649 EUR",
  "3" = "1,650 - 2,299 EUR",
  "4" = "2,300 - 3,799 EUR",
  "5" = "3,800 EUR or more"
)

results$income_label <- factor(
  labels[results$income_group],
  levels = unname(labels)
)

# 9. Visualizacion cientifica
p <- ggplot(
  results,
  aes(
    x = income_label,
    y = adjusted_pct
  )
) +
  geom_point(
    size = 3.5,
    colour = "#28788C"
  ) +
  geom_errorbar(
    aes(
      ymin = ci_lower,
      ymax = ci_upper
    ),
    width = 0.15,
    linewidth = 0.8,
    colour = "#28788C"
  ) +
  geom_text(
    aes(
      label = sprintf("%.1f%%", adjusted_pct)
    ),
    vjust = -2.5,
    size = 3.5
  ) +
  expand_limits(y = 0) +
  scale_y_continuous(
    expand = expansion(mult = c(0, 0.18))
  ) +
  labs(
    title = "Socioeconomic inequalities in mental healthcare",
    subtitle = paste(
      "Adjusted probabilities with approximate 95% CIs"
    ),
    x = "Monthly net household income",
    y = "Adjusted probability (%)",
    caption = paste(
      "Source: ESdE 2025. Own analysis. n = 3,215.",
      "Adjusted for age, sex and household size."
    )
  ) +
  theme_minimal(base_size = 12) +
  theme(
    plot.title = element_text(face = "bold"),
    panel.grid.major.x = element_blank(),
    panel.grid.minor = element_blank()
  )

print(p)

ggsave(
  "figures/adjusted_probabilities.png",
  plot = p,
  width = 11,
  height = 6,
  dpi = 300
)

cat("\n=== ANALISIS COMPLETADO ===\n")
