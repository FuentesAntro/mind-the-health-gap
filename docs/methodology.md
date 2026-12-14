
# Methodological documentation

## Study design

Exploratory cross-sectional observational study
using the Spanish Health Survey 2025 (ESdE 2025).

## Research objective

To investigate socioeconomic inequalities in unmet
mental healthcare needs among individuals reporting
a need for mental healthcare in Spain.

## Population and eligibility

- Original adult sample: 21,641 respondents.
- No reported mental healthcare need: 17,850.
- Missing outcome information: 543.
- Respondents reporting healthcare needs: 3,248.
- Missing household income: 33.
- Final analytical sample: 3,215.
- Unmet healthcare needs in analytical sample: 782.

## Variable definitions

| Variable | Role |
|---|---|
| M4 | Mental healthcare needs and access |
| M5 | Reasons for unmet healthcare needs |
| INGRESOS | Main socioeconomic exposure |
| EDADa | Age |
| SEXOa | Sex |
| household_size | Household composition |
| FACTORADULTO | Survey sampling weight |
| PROXY_0 | Respondent type |

## Statistical strategy

The analytical pipeline includes weighted descriptive
statistics, multivariable logistic regression,
adjusted probabilities and marginal contrasts.

Models adjust for age, sex and household size.

Sensitivity analyses assess age restrictions,
proxy responses, non-linear age specification
and alternative approximate survey designs.

## Conceptual framework

The study draws on social epidemiology, medical
anthropology and structural vulnerability.

Household income may influence healthcare access
through financial resources, available time,
institutional barriers and service availability.

The following diagram represents hypothetical
relationships rather than demonstrated causal effects.

```mermaid
flowchart TD
    A[Age and sex] --> B[Household income]
    A --> C[Mental health status]
    D[Education] --> B
    D --> E[Healthcare access barriers]
    F[Household composition] --> B
    B --> E
    B --> C
    C --> G[Perceived healthcare need]
    E --> G
    E --> H[Unmet healthcare needs]
    C --> H
```

Selection into the analytical population depends
on reported healthcare needs. This may introduce
selection bias.

The conceptual framework was developed after the
initial exploratory analysis and is not preregistered.

## Missing data

Complete-case analysis was used for regression models.

Missing outcome and income information was examined.

Extreme non-response scenarios were calculated
to illustrate uncertainty associated with missing
outcome information.

## Survey design

Official adult survey weights were incorporated.

The original multistage sampling design could not
be fully reconstructed from the available microdata.

Confidence intervals and statistical tests should
therefore be considered approximate.

## Data governance

The study uses publicly available anonymised
survey microdata from INE.

Individual-level datasets are excluded from the
public repository.

Only source code, aggregated statistical results,
scientific figures and project documentation
are intended for publication.

## Interpretation

Results represent exploratory statistical associations,
not causal effects.

Residual confounding, reverse causality, selection
bias and measurement limitations remain possible.

## Artificial intelligence disclosure

Generative AI assisted with code development,
documentation and scientific drafting.

The author is responsible for reviewing the code,
verifying the results and interpreting the findings.

## Official documentation

INE:
https://www.ine.es/dyngs/Prensa/es/ESdE2025.htm

STROBE:
https://www.strobe-statement.org/checklists/
