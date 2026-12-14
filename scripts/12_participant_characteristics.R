
# ============================================================
# MIND THE HEALTH GAP
# 12 - Participant characteristics
# Fuente: ESdE 2025
# ============================================================

library(survey)
library(dplyr)

# 1. Recuperar la poblacion de los modelos
source("scripts/07_logistic_regression.R")

sample <- design_model$variables

stopifnot(
  nrow(sample) == 3215,
  all(sample$SEXOa %in% c(1, 2)),
  all(sample$FACTORADULTO > 0),
  !anyNA(sample$FACTORADULTO)
)

# 2. Funcion para describir cada grupo
describe_group <- function(data, group_name) {

  w <- data$FACTORADULTO

  data.frame(
    group = group_name,
    sample_size = nrow(data),

    mean_age = weighted.mean(
      data$EDADa, w
    ),

    male_pct = weighted.mean(
      data$SEXOa == 1, w
    ) * 100,

    female_pct = weighted.mean(
      data$SEXOa == 2, w
    ) * 100,

    mean_household_size = weighted.mean(
      data$household_size, w
    ),

    income_group1_pct = weighted.mean(
      data$income_group == "1", w
    ) * 100,

    income_group2_pct = weighted.mean(
      data$income_group == "2", w
    ) * 100,

    income_group3_pct = weighted.mean(
      data$income_group == "3", w
    ) * 100,

    income_group4_pct = weighted.mean(
      data$income_group == "4", w
    ) * 100,

    income_group5_pct = weighted.mean(
      data$income_group == "5", w
    ) * 100
  )
}

# 3. Crear los grupos
met <- sample[
  sample$unmet_mental_healthcare == 0,
]

unmet <- sample[
  sample$unmet_mental_healthcare == 1,
]

# 4. Tabla descriptiva
characteristics <- rbind(
  describe_group(sample, "Overall"),
  describe_group(met, "Met needs"),
  describe_group(unmet, "Unmet needs")
)

characteristics <- characteristics %>%
  mutate(
    across(where(is.numeric), ~round(.x, 2))
  )

cat("\n=== PARTICIPANT CHARACTERISTICS ===\n")

print(
  as.data.frame(
    t(characteristics[, -1])
  )
)

print(characteristics)

# 5. Exportar resultados
write.csv(
  characteristics,
  "results/participant_characteristics.csv",
  row.names = FALSE
)

cat("\n=== ANALYSIS COMPLETED ===\n")
