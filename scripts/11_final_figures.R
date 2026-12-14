
# ============================================================
# MIND THE HEALTH GAP
# 11 - Final scientific figures
# Fuente: ESdE 2025
# ============================================================

library(ggplot2)

dir.create("figures", showWarnings = FALSE)

# 1. Importar resultados estadisticos
probabilities <- read.csv(
  "results/adjusted_probabilities.csv"
)

contrasts <- read.csv(
  "results/marginal_contrasts.csv"
)

# 2. Etiquetas de ingresos
income_labels <- c(
  "1" = "< 1,100 EUR",
  "2" = "1,100 - 1,649 EUR",
  "3" = "1,650 - 2,299 EUR",
  "4" = "2,300 - 3,799 EUR",
  "5" = "3,800 EUR or more"
)

probabilities$income_label <- factor(
  income_labels[
    as.character(probabilities$income_group)
  ],
  levels = unname(income_labels)
)

# 3. Tema grafico comun
scientific_theme <- theme_minimal(
  base_size = 12
) +
  theme(
    plot.title = element_text(
      face = "bold",
      size = 15
    ),
    plot.subtitle = element_text(size = 10),
    panel.grid.minor = element_blank(),
    panel.grid.major.x = element_blank(),
    plot.caption = element_text(
      size = 9,
      colour = "grey35"
    ),
    plot.title.position = "plot"
  )

# 4. Figura 1: probabilidades ajustadas
p1 <- ggplot(
  probabilities,
  aes(
    x = income_label,
    y = adjusted_pct
  )
) +
  geom_errorbar(
    aes(
      ymin = ci_lower,
      ymax = ci_upper
    ),
    width = 0.13,
    linewidth = 0.8,
    colour = "#28788C"
  ) +
  geom_point(
    size = 3.5,
    colour = "#28788C"
  ) +
  geom_text(
    aes(
      y = ci_upper + 1,
      label = sprintf("%.1f%%", adjusted_pct)
    ),
    size = 3.5
  ) +
  scale_y_continuous(
    limits = c(0, NA),
    expand = expansion(mult = c(0, 0.15))
  ) +
  labs(
    title = "Income inequalities in unmet mental healthcare needs",
    subtitle = paste(
      "Among respondents reporting a need for mental healthcare.",
      "Approximate 95% confidence intervals."
    ),
    x = "Monthly net household income",
    y = "Adjusted probability (%)",
    caption = paste(
      "Source: ESdE 2025. Own analysis. n = 3,215.\n",
      "Adjusted for age, sex and household size."
    )
  ) +
  scientific_theme

# 5. Preparar contrastes marginales
contrast_labels <- c(
  "group1_vs_5" = "< 1,100 EUR",
  "group2_vs_5" = "1,100 - 1,649 EUR",
  "group3_vs_5" = "1,650 - 2,299 EUR",
  "group4_vs_5" = "2,300 - 3,799 EUR"
)

contrasts$income_label <- factor(
  contrast_labels[contrasts$comparison],
  levels = rev(unname(contrast_labels))
)

# 6. Figura 2: diferencias ajustadas
p2 <- ggplot(
  contrasts,
  aes(
    x = difference_pp,
    y = income_label
  )
) +
  geom_vline(
    xintercept = 0,
    linetype = "dashed",
    colour = "grey50"
  ) +
  geom_segment(
    aes(
      x = ci_lower,
      xend = ci_upper,
      yend = income_label
    ),
    linewidth = 0.9,
    colour = "#28788C"
  ) +
  geom_point(
    size = 3.5,
    colour = "#28788C"
  ) +
  geom_text(
    aes(
      label = sprintf("%+.1f pp", difference_pp)
    ),
    vjust = -1.4,
    size = 3.5
  ) +
  labs(
    title = "Adjusted inequalities in mental healthcare access",
    subtitle = paste(
      "Reference: households earning 3,800 EUR or more.",
      "Approximate 95% confidence intervals."
    ),
    x = "Adjusted difference (percentage points)",
    y = NULL,
    caption = paste(
      "Source: ESdE 2025. Own analysis. n = 3,215.\n",
      "Adjusted for age, sex and household size.",
      "Pointwise confidence intervals."
    )
  ) +
  scientific_theme

# 7. Mostrar figuras
print(p1)
print(p2)

# 8. Exportar figuras en alta resolucion
ggsave(
  "figures/final_adjusted_probabilities.png",
  plot = p1,
  width = 12,
  height = 6,
  dpi = 300
)

ggsave(
  "figures/final_marginal_differences.png",
  plot = p2,
  width = 11,
  height = 6,
  dpi = 300
)

ggsave(
  "figures/final_adjusted_probabilities.pdf",
  plot = p1,
  width = 12,
  height = 6
)

ggsave(
  "figures/final_marginal_differences.pdf",
  plot = p2,
  width = 11,
  height = 6
)

cat("\n=== FINAL FIGURES COMPLETED ===\n")
