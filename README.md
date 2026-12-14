
# Mind the Health Gap

### Socioeconomic inequalities in unmet mental healthcare needs in Spain

**Health Data Analytics | Medical Anthropology | Social Epidemiology**

![Python](https://img.shields.io/badge/Python-Data%20Engineering-blue)
![R](https://img.shields.io/badge/R-Social%20Epidemiology-276DC3)
![SQL](https://img.shields.io/badge/SQL-DuckDB-yellow)
![Quarto](https://img.shields.io/badge/Quarto-Scientific%20Reporting-blue)
![Tests](https://img.shields.io/badge/Local%20Tests-10%20Passed-green)

## Overview

Mind the Health Gap is an independent research project
investigating socioeconomic inequalities in access to
mental healthcare in Spain using official microdata
from the Spanish Health Survey 2025 (ESdE 2025).

The project combines data engineering, statistical
modelling, social epidemiology and medical anthropology
to examine the relationship between household income
and unmet mental healthcare needs.

## Research question

Are lower household income levels associated with
a higher probability of unmet mental healthcare needs
among individuals reporting a need for mental healthcare
in Spain?

## Key findings

| Indicator | Result |
|---|---:|
| Adult survey records | 21,641 |
| Household member records | 51,295 |
| Respondents reporting healthcare needs | 3,248 |
| Final analytical sample | 3,215 |
| Weighted unmet needs prevalence | 24.39% |
| Approximate 95% confidence interval | 22.57–26.22% |
| Largest adjusted income difference | 12.32 percentage points |
| Global income association, approximate p-value | 0.0067 |
| Automated tests passed locally | 10/10 |

Respondents from several lower and middle-income
household categories showed higher adjusted probabilities
of unmet mental healthcare needs than respondents
from the highest-income category.

These associations remained relatively stable across
the sensitivity analyses performed.

The study is observational and exploratory.
Results should not be interpreted as causal effects.

## Main results

### Adjusted probabilities

![Adjusted probabilities](figures/final_adjusted_probabilities.png)

### Adjusted income differences

![Adjusted differences](figures/final_marginal_differences.png)

### Sensitivity analysis

![Sensitivity analysis](figures/sensitivity_analysis.png)

## Data source

Spanish Health Survey 2025 (ESdE 2025).

National Statistics Institute of Spain (INE).

Official website:

https://www.ine.es/

The analysis integrates adult and household microdata
to examine socioeconomic differences in healthcare access.

Individual-level microdata are not distributed
through this repository.

## Methodology

- Data quality auditing and validation.
- Adult and household dataset integration.
- Survey-weighted descriptive statistics.
- Multivariable weighted logistic regression.
- Marginal adjusted probabilities.
- Adjusted probability differences.
- Sensitivity analyses.
- Missing data and non-response assessment.
- Automated data quality and consistency tests.

Regression models adjust for age, sex and household size.

## Medical anthropology perspective

Healthcare access is examined not only as an individual
outcome but also as a phenomenon shaped by social,
economic and institutional conditions.

The interpretation draws on the concepts of structural
vulnerability, social determinants of health and
multidimensional healthcare access.

Financial constraints, waiting times and other barriers
are considered within this broader analytical framework.

## Technology stack

| Technology | Application |
|---|---|
| Python | Data processing and quality auditing |
| Pandas | Data manipulation |
| NumPy | Numerical computations |
| PyArrow | Parquet data management |
| SQL | Dataset integration |
| DuckDB | Analytical database operations |
| R | Statistical inference |
| survey | Weighted statistical modelling |
| ggplot2 | Scientific visualisation |
| pytest | Automated testing |
| Quarto | Scientific reporting |
| Git | Version control |

## Repository structure

    mind-the-health-gap/
    |
    +-- data/       Local microdata, excluded from Git
    +-- docs/       Methodological documentation
    +-- figures/    Scientific visualisations
    +-- report/     Quarto technical report
    +-- results/    Aggregated statistical outputs
    +-- scripts/    Python and R analysis scripts
    +-- sql/        Dataset integration queries
    +-- tests/      Automated data quality tests

## Analytical workflow

| Script | Purpose |
|---|---|
| 01_data_audit.py | Data quality assessment |
| 02_weighted_descriptive.py | Weighted descriptive analysis |
| 03_integrate_households.py | Adult-household integration |
| 04_income_inequalities.py | Income inequalities |
| 05_prepare_r.py | Preparation of analytical data |
| 06_survey_estimates.R | Survey-weighted inference |
| 07_logistic_regression.R | Multivariable regression |
| 08_adjusted_probabilities.R | Marginal estimates |
| 09_sensitivity_analysis.R | Robustness assessment |
| 10_missing_data_analysis.R | Missing data analysis |
| 11_final_figures.R | Scientific visualisations |
| 12_participant_characteristics.R | Sample description |

## Quality assurance

Ten automated tests passed during local development.

The tests assess:

- Sample size and identifier uniqueness.
- Household integration integrity.
- Validity of survey weights.
- Income and outcome coding.
- Analytical sample consistency.
- Weighted prevalence estimates.
- Agreement between Python and R results.

These tests verify selected technical properties
of the analytical pipeline rather than establishing
independent scientific validity.

## Scientific report

- [Quarto source](report/report.qmd)
- [HTML technical report](report/report.html)

The HTML report can be downloaded and opened
locally in a web browser.

## Reproducibility

The project separates individual-level microdata
from aggregated results, source code and visualisations.

The numbered scripts describe the analytical workflow.

Python dependencies are documented in requirements.txt.

The analysis and automated tests have been executed
locally. Full reproduction in a clean environment
remains to be verified.

## Limitations

- Cross-sectional observational research design.
- Self-reported healthcare needs.
- Potential selection bias.
- Possible residual confounding.
- Household income is not equivalised.
- Potential non-response bias.
- Incomplete reconstruction of the original survey design.

Confidence intervals and statistical tests should
therefore be interpreted as approximate.

## Reporting standards

The technical report is informed by STROBE
recommendations for cross-sectional observational studies.

Formal checklist assessment remains pending.

## Author

**Antonio Fuentes Moreno**

Social and Cultural Anthropology.

Master's student in Data Science Applied
to the Social Sciences.

Research interests:

- Medical anthropology.
- Health data analytics.
- Social epidemiology.
- Health inequalities.
- Social determinants of health.

## Project status

Exploratory research project and professional portfolio.

This is an independent analysis, not an official
INE publication or a peer-reviewed scientific article.

## License and data attribution

The original source code is released under the MIT License.

The Spanish Health Survey 2025 microdata and official
documentation remain subject to their original terms
of use and redistribution.

Primary data source: INE (www.ine.es).

All statistical results are the author's own elaboration.

- Official survey:
  https://www.ine.es/dyngs/Prensa/es/ESdE2025.htm

- INE terms of reuse:
  https://www.ine.es/aviso_legal/
