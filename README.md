[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25191742.svg)](https://doi.org/10.5281/zenodo.25191742)

# Mind the Health Gap

### Desigualdades socioeconómicas en el acceso a la atención en salud mental en España

**Health Data Analytics · Medical Anthropology · Social Epidemiology**

Análisis exploratorio de los microdatos de la Encuesta de Salud de España 2025 (ESdE 2025) mediante Python, SQL y R: integración de información sanitaria y socioeconómica, regresión logística ponderada, estimación de probabilidades ajustadas y evaluación de la robustez de los resultados.

![Python](https://img.shields.io/badge/Python-3776AB?logo=python&logoColor=white)
![R](https://img.shields.io/badge/R-276DC3?logo=r&logoColor=white)
![SQL](https://img.shields.io/badge/SQL-DuckDB-FFF000?logo=duckdb&logoColor=black)
![Parquet](https://img.shields.io/badge/Data-Apache%20Parquet-28788C)
![Survey](https://img.shields.io/badge/Statistics-Survey%20Weighted-276DC3)
![Quarto](https://img.shields.io/badge/Reporting-Quarto-39729E)
![Tests](https://img.shields.io/badge/pytest-10%20passed%20locally-228B22?logo=pytest&logoColor=white)
![Scripts](https://img.shields.io/badge/Analysis%20Scripts-12-0077B5)
![STROBE](https://img.shields.io/badge/STROBE-Preliminary%20assessment-orange)
![License](https://img.shields.io/badge/Code%20License-MIT-blue)
![Citation](https://img.shields.io/badge/Citation-CFF-blue)
![Status](https://img.shields.io/badge/Estado-Estudio%20exploratorio-orange)

<p align="center">
  <img src="figures/final_adjusted_probabilities.png" alt="Probabilidad ajustada de necesidades de atención mental no satisfechas según los ingresos del hogar" width="95%">
</p>

<p align="center">
  <a href="report/report.qmd"><strong>Informe científico (Quarto)</strong></a> ·
  <a href="report/report.html">Informe HTML (descargar y abrir en el navegador)</a> ·
  <a href="docs/methodology.md">Metodología</a> ·
  <a href="docs/strobe_checklist.md">Evaluación STROBE</a>
</p>

---

## Índice

- [Resumen del proyecto](#resumen-del-proyecto)
- [Objetivos](#objetivos)
- [Contexto y marco teórico](#contexto-y-marco-teórico)
- [Arquitectura metodológica](#arquitectura-metodológica)
- [Metodología](#metodología)
- [Resultados](#resultados)
- [Análisis de sensibilidad](#análisis-de-sensibilidad)
- [Control de calidad y datos ausentes](#control-de-calidad-y-datos-ausentes)
- [Discusión desde la antropología médica](#discusión-desde-la-antropología-médica)
- [Tecnologías utilizadas](#tecnologías-utilizadas)
- [Estructura del repositorio](#estructura-del-repositorio)
- [Scripts del proyecto](#scripts-del-proyecto)
- [Reproducibilidad y entorno computacional](#reproducibilidad-y-entorno-computacional)
- [Fuentes de datos](#fuentes-de-datos)
- [Limitaciones](#limitaciones)
- [Próximas líneas de desarrollo](#próximas-líneas-de-desarrollo)
- [Ciencia abierta](#ciencia-abierta)
- [Cómo citar este proyecto](#cómo-citar-este-proyecto)
- [Referencias bibliográficas](#referencias-bibliográficas)
- [Licencia y atribución](#licencia-y-atribución)
- [Autor](#autor)

---

## Resumen del proyecto

Mind the Health Gap estudia la relación entre los ingresos mensuales netos del hogar y las necesidades de atención en salud mental no satisfechas en España, entre las personas de 15 años o más que declaran haber necesitado dicha atención durante los últimos doce meses.

El proyecto combina ingeniería de datos, análisis estadístico de encuestas, epidemiología social y antropología médica. El flujo de trabajo integra dos ficheros oficiales de microdatos y separa el procesamiento de los datos, la estimación estadística, la validación técnica y la comunicación científica.

| Indicador | Resultado |
|---|---:|
| Registros del fichero de adultos | 21.641 |
| Variables originales del fichero de adultos | 446 |
| Registros de miembros del hogar | 51.295 |
| Hogares distintos en el fichero de hogares | 21.905 |
| Registros de adultos integrados con éxito | 21.641 (100 %) |
| Personas que declararon necesitar atención mental | 3.248 |
| Personas con alguna necesidad no satisfecha | 788 |
| Muestra analítica de los modelos | 3.215 |
| Casos de necesidad no satisfecha en los modelos | 782 |
| **Proporción ponderada de necesidades no satisfechas** | **24,39 %** |
| IC 95 % aproximado de la proporción general | 22,57–26,22 % |
| Mayor diferencia ajustada respecto a la categoría de mayor ingreso | **12,32 puntos porcentuales** |
| Contraste global de ingresos (modelo principal) | p ≈ 0,0067 |
| Scripts de análisis | 12 (5 Python y 7 R) |
| Pruebas automatizadas superadas localmente | 10/10 |
| Versión archivada | v1.0.0 |
| DOI de la versión v1.0.0 | [10.5281/zenodo.25191742](https://doi.org/10.5281/zenodo.25191742) |

> Estudio independiente, observacional y exploratorio. Las estimaciones se refieren a quienes declaran necesitar atención mental, no a toda la población española. Los resultados no permiten establecer causalidad y no constituyen una publicación oficial del INE ni un artículo revisado por pares.

---

## Objetivos

### Objetivo general

Analizar las desigualdades socioeconómicas en la satisfacción de las necesidades de atención en salud mental mediante un procedimiento documentado de integración, procesamiento y análisis de microdatos oficiales.

### Objetivos específicos

- Integrar los ficheros de adultos y hogares, verificando la unicidad de los identificadores y la cardinalidad de la unión.
- Estimar la frecuencia de necesidades de atención mental no satisfechas incorporando los pesos de la encuesta.
- Examinar la distribución de los motivos declarados de falta de acceso.
- Comparar las estimaciones entre categorías de ingresos del hogar.
- Evaluar las asociaciones ajustadas por edad, sexo y tamaño del hogar mediante regresión logística ponderada.
- Comunicar las magnitudes de las diferencias mediante probabilidades ajustadas y contrastes en puntos porcentuales.
- Evaluar la sensibilidad de los resultados a decisiones analíticas y a la falta de respuesta.
- Documentar el proceso y facilitar su reproducción mediante código, pruebas automatizadas y un informe científico en Quarto.

---

## Contexto y marco teórico

El acceso sanitario no depende exclusivamente de la existencia de recursos asistenciales. Las posibilidades de reconocer una necesidad, buscar ayuda y recibir atención también están condicionadas por factores económicos, sociales, culturales e institucionales.

Este trabajo utiliza tres perspectivas complementarias:

| Perspectiva | Aplicación al estudio |
|---|---|
| Epidemiología social | Distribución de las desigualdades sanitarias según la posición socioeconómica |
| Antropología médica | Interpretación de las necesidades percibidas y de las barreras materiales, culturales e institucionales |
| Ciencia de datos sanitaria | Integración de microdatos, control de calidad, estimación y comunicación de resultados |

El marco multidimensional de acceso sanitario de Levesque et al. (2013) permite situar las barreras de disponibilidad, asequibilidad y aceptabilidad en una interpretación más amplia del acceso. El concepto de vulnerabilidad estructural de Quesada et al. (2011) aporta una lente antropológica para comprender las restricciones sobre las posibilidades de obtener atención.

La investigación de Urbanos-Garrido y Agúndez (2025), basada en las encuestas europeas de salud de 2014 y 2020, constituye un antecedente directamente relacionado con las desigualdades en atención mental en España. El presente proyecto utiliza una edición posterior y una medida distinta del acceso; no es una réplica directa ni un análisis de tendencia temporal.

### Pregunta de investigación

¿Existe una asociación entre los ingresos mensuales del hogar y las necesidades de atención en salud mental no satisfechas entre quienes declaran haber necesitado atención en España?

---

## Arquitectura metodológica

```mermaid
flowchart TD
    A[ESdE 2025 - Fichero adultos] --> C[Python - Auditoría y recodificación]
    B[ESdE 2025 - Fichero hogares] --> D[Python - Lectura de ancho fijo y control de hogares]
    C --> E[DuckDB / SQL - Integración]
    D --> E
    E --> F[Parquet integrado]
    F --> G[Python - Estadística descriptiva ponderada]
    F --> H[CSV analítico para R]
    H --> I[R - Diseño muestral aproximado]
    I --> J[Regresión logística ponderada]
    J --> K[Probabilidades ajustadas y contrastes]
    J --> L[Análisis de sensibilidad]
    I --> M[Datos ausentes y descripción de participantes]
    G --> N[Resultados agregados]
    K --> N
    L --> N
    M --> N
    N --> O[Figuras científicas]
    F --> P[pytest - Calidad y consistencia]
    N --> P
    N --> Q[Quarto - Informe científico]
    O --> Q
```

La arquitectura distingue las operaciones sobre microdatos individuales, que se realizan localmente, de los productos agregados destinados a publicación.

---

## Metodología

### 1. Diseño del estudio

Estudio transversal exploratorio a partir de los microdatos anonimizados de acceso público de la Encuesta de Salud de España 2025, elaborada por el Instituto Nacional de Estadística y el Ministerio de Sanidad.

### 2. Integración de los ficheros de adultos y hogares

| Fuente | Formato utilizado | Unidad de observación | Registros |
|---|---|---|---:|
| ESdE adulto | Parquet | Persona seleccionada | 21.641 |
| ESdE hogar | TXT de ancho fijo | Miembro del hogar | 51.295 |
| Hogares consolidados | Tabla intermedia | Hogar | 21.905 |

El fichero de hogares se lee conforme al diseño de registro del INE. Antes de consolidarlo a una fila por hogar se comprueba la consistencia de las variables de interés entre sus miembros. La unión con adultos se realiza mediante las claves `CCAA` e `IDENTHOGAR`.

```mermaid
flowchart LR
    A[Adultos: 21.641] --> D[LEFT JOIN por CCAA e IDENTHOGAR]
    B[Miembros del hogar: 51.295] --> C[Hogares únicos: 21.905]
    C --> D
    D --> E[Adultos integrados: 21.641]
```

Se preservan los registros originales de adultos y se obtiene una coincidencia completa con los hogares sin multiplicar filas. Los diccionarios originales se utilizan para interpretar posiciones, códigos y categorías.

### 3. Selección de la población analítica

```mermaid
flowchart TD
    A[Adultos encuestados: n = 21.641]
    A --> B[Sin necesidad declarada: n = 17.850]
    A --> C[Sin respuesta a M4: n = 543]
    A --> D[Necesidad declarada: n = 3.248]
    D --> E[Ingresos desconocidos: n = 33]
    D --> F[Muestra analítica: n = 3.215]
    F --> G[Necesidades satisfechas: n = 2.433]
    F --> H[Necesidades no satisfechas: n = 782]
    classDef sample fill:#e2f1f3,stroke:#28788c,color:#173e48;
    class D,F sample;
```

Los tamaños muestrales del diagrama son recuentos sin ponderar. Los análisis descriptivos generales incluyen las 3.248 personas con necesidad declarada; los modelos utilizan las 3.215 con información completa de las covariables seleccionadas.

### 4. Definición de las variables

| Variable | Descripción | Función |
|---|---|---|
| `M4` | Atención mental necesitada y recibida en los últimos 12 meses | Resultado original |
| `unmet_mental_healthcare` | Indicador binario de necesidad no satisfecha | Variable dependiente |
| `M5` | Motivo por el que no se recibió consulta o tratamiento | Análisis de barreras |
| `INGRESOS` | Ingresos mensuales netos del hogar | Exposición socioeconómica |
| `EDADa` | Edad de la persona seleccionada | Covariable |
| `SEXOa` | Sexo registrado en la encuesta | Covariable |
| `NADULTOS`, `NMENORES` | Número de adultos y menores | Cálculo del tamaño del hogar |
| `FACTORADULTO` | Factor de elevación del adulto | Ponderación |
| `CCAA`, `ESTRATO` | Comunidad autónoma y estrato del hogar | Diseño aproximado |
| `PROXY_0` | Identificación del informante directo o sustituto | Sensibilidad |

La variable dependiente se construye a partir de `M4`:

| Código original | Interpretación | Variable derivada |
|---|---|---|
| 1 | Necesitó atención y la recibió siempre | 0 |
| 2 | Necesitó atención y no la recibió al menos en una ocasión | 1 |
| 3 | No necesitó atención mental | Fuera de la población analítica |
| 9 | No contesta | Información ausente |

Los ingresos se conservan como una variable categórica de cinco intervalos originales. No son quintiles de renta ni ingresos equivalizados. La categoría de 3.800 € o más se utiliza como referencia.

### 5. Ponderación y diseño muestral

Se utiliza el factor de elevación `FACTORADULTO` para las estimaciones descriptivas y los modelos. La proporción ponderada de necesidades no satisfechas se calcula como:

```text
Proporción ponderada = suma(peso × indicador de necesidad no satisfecha)
                       / suma(pesos de personas con necesidad declarada)
```

Para la inferencia se utiliza el paquete `survey` de R. El diseño disponible aproxima la estratificación mediante la interacción entre comunidad autónoma y estrato del hogar. Al no disponer de los identificadores de sección censal en los ficheros analíticos, se emplea `ids = ~1`.

El diseño se construye antes de seleccionar la subpoblación de interés. No se reconstruye el diseño original multietápico completo: **los errores estándar, los intervalos de confianza y los contrastes deben considerarse aproximados.**

### 6. Modelización estadística

Se ajustan dos modelos logísticos ponderados mediante `survey::svyglm` con familia `quasibinomial`, sobre la misma muestra de 3.215 participantes.

| Modelo | Predictores |
|---|---|
| Modelo 1 | Ingresos, edad en décadas y sexo |
| Modelo 2 (principal) | Ingresos, edad en décadas, sexo y tamaño del hogar |

El modelo principal se resume como:

```text
logit[P(Y = 1)] = β0 + β1·I(ingreso=1) + β2·I(ingreso=2)
                    + β3·I(ingreso=3) + β4·I(ingreso=4)
                    + β5·edad/10 + β6·sexo + β7·tamaño_hogar
```

Se estiman odds ratios (OR), intervalos de confianza puntuales aproximados del 95 % y un contraste global de Wald para la variable ingresos. Las probabilidades estandarizadas y sus diferencias se obtienen mediante `svypredmeans` y `svycontrast`. Los contrastes individuales no se ajustan por comparaciones múltiples.

Las covariables se seleccionan por su relevancia sustantiva y para describir asociaciones ajustadas, no como un conjunto de ajuste causal suficiente. El estudio y su marco conceptual se han desarrollado de forma exploratoria, sin prerregistro.

---

## Resultados

### 1. Características de los participantes

| Característica | Total | Atención satisfecha | Atención no satisfecha |
|---|---:|---:|---:|
| Participantes (n) | 3.215 | 2.433 | 782 |
| Edad media (años) | 44,29 | 44,42 | 43,88 |
| Hombres (%) | 36,65 | 38,39 | 31,29 |
| Mujeres (%) | 63,35 | 61,61 | 68,71 |
| Tamaño medio del hogar | 2,73 | 2,73 | 2,70 |
| Menos de 1.100 € (%) | 14,81 | 14,42 | 16,02 |
| 1.100–1.649 € (%) | 17,07 | 16,06 | 20,17 |
| 1.650–2.299 € (%) | 29,45 | 28,69 | 31,80 |
| 2.300–3.799 € (%) | 22,55 | 23,19 | 20,59 |
| 3.800 € o más (%) | 16,11 | 17,64 | 11,41 |

Los recuentos son muestrales y las medias y porcentajes están ponderados. Los porcentajes describen la composición de cada columna, no el riesgo individual de no recibir atención dentro de cada categoría.

Fuente: [`participant_characteristics.csv`](results/participant_characteristics.csv).

### 2. Necesidades de atención mental no satisfechas

Entre las 3.248 personas que declararon necesitar atención, 788 manifestaron no haberla recibido al menos una vez.

| Indicador | Estimación |
|---|---:|
| Proporción sin ponderar | 24,26 % |
| **Proporción ponderada** | **24,39 %** |
| IC 95 % aproximado | 22,57–26,22 % |

Esta estimación es condicional a la necesidad declarada. No debe interpretarse como el porcentaje de todos los residentes en España con dificultades de acceso a la atención mental.

### 3. Motivos declarados de falta de atención

| Motivo (M5) | Frecuencia muestral | Porcentaje ponderado |
|---|---:|---:|
| **Lista de espera** | 333 | **41,36 %** |
| **No podía permitírselo** | 190 | **26,70 %** |
| Otras razones | 132 | 15,97 % |
| Falta de tiempo por trabajo o cuidados | 33 | 4,41 % |
| Desconocimiento de dónde buscar ayuda | 25 | 3,61 % |
| Miedo a la consulta o tratamiento | 24 | 2,47 % |
| No contesta | 20 | 1,73 % |
| Miedo a reacciones negativas del entorno | 9 | 1,56 % |
| Confidencialidad y confianza | 11 | 1,11 % |
| Distancia o ausencia de transporte | 11 | 1,09 % |
| Total | 788 | 100 %* |

\* Las diferencias en la suma de porcentajes se deben al redondeo.

Las listas de espera y las dificultades económicas representan conjuntamente el **68,06 %** de la distribución ponderada de motivos declarados, incluyendo la no respuesta en el denominador. No son prevalencias de barreras en toda la población ni permiten atribuir causalidad a cada mecanismo.

Fuente: [`weighted_barriers.csv`](results/weighted_barriers.csv).

### 4. Desigualdades económicas sin ajustar

| Ingresos mensuales netos del hogar | n | Casos | Proporción ponderada | IC 95 % aprox. |
|---|---:|---:|---:|---:|
| Menos de 1.100 € | 614 | 161 | 26,54 % | 22,00–31,08 % |
| 1.100–1.649 € | 669 | 177 | 28,99 % | 24,51–33,46 % |
| 1.650–2.299 € | 936 | 239 | 26,48 % | 23,03–29,94 % |
| 2.300–3.799 € | 631 | 144 | 22,39 % | 18,64–26,13 % |
| 3.800 € o más | 365 | 61 | 17,37 % | 12,84–21,91 % |

<p align="center">
  <img src="figures/income_inequalities.png" alt="Desigualdades de ingresos en necesidades no satisfechas antes del ajuste" width="90%">
</p>

La diferencia ponderada entre las categorías extremas es de aproximadamente 9,16 puntos porcentuales. La asociación no sigue un gradiente estrictamente monotónico: el segundo grupo de ingresos presenta la estimación más elevada.

Fuentes: [`income_inequalities.csv`](results/income_inequalities.csv), [`survey_income_estimates.csv`](results/survey_income_estimates.csv).

### 5. Regresión logística ponderada

| Variable | OR ajustada (modelo 2) | IC 95 % aprox. |
|---|---:|---:|
| Menos de 1.100 € | 1,79 | 1,17–2,73 |
| 1.100–1.649 € | **2,03** | **1,36–3,05** |
| 1.650–2.299 € | 1,79 | 1,23–2,60 |
| 2.300–3.799 € | 1,40 | 0,95–2,07 |
| 3.800 € o más | 1,00 | Referencia |
| Edad (incremento de 10 años) | 0,97 | 0,92–1,03 |
| Mujeres frente a hombres | 1,35 | 1,09–1,68 |
| Tamaño del hogar (una persona adicional) | 1,03 | 0,93–1,13 |

El contraste global de ingresos del modelo principal presenta un valor p aproximado de 0,0067. Las tres primeras categorías tienen odds ratios superiores a uno e intervalos puntuales que no incluyen la unidad.

Una OR de 2,03 expresa una asociación en términos de *odds* (cociente entre la probabilidad de ocurrencia y la de no ocurrencia), no una duplicación de la probabilidad individual. Por ello, se complementa el modelo con estimaciones marginales.

Fuente: [`logistic_regression_results.csv`](results/logistic_regression_results.csv).

### 6. Probabilidades ajustadas

| Ingresos mensuales | Probabilidad ajustada | IC 95 % aprox. |
|---|---:|---:|
| Menos de 1.100 € | 26,67 % | 21,74–31,61 % |
| 1.100–1.649 € | **29,26 %** | 24,57–33,95 % |
| 1.650–2.299 € | 26,71 % | 23,22–30,19 % |
| 2.300–3.799 € | 22,25 % | 18,53–25,97 % |
| 3.800 € o más | **16,94 %** | 12,44–21,44 % |

<p align="center">
  <img src="figures/final_adjusted_probabilities.png" alt="Probabilidades ajustadas de necesidades de atención mental no satisfechas según ingresos" width="95%">
</p>

Las diferencias observadas persisten después de ajustar por edad, sexo y tamaño del hogar. La estandarización permite comparar las categorías bajo una distribución común de las covariables consideradas.

Fuente: [`adjusted_probabilities.csv`](results/adjusted_probabilities.csv).

### 7. Diferencias ajustadas en puntos porcentuales

| Ingresos frente a la categoría de 3.800 € o más | Diferencia ajustada | IC 95 % aprox. |
|---|---:|---:|
| Menos de 1.100 € | +9,73 pp | 2,82–16,64 |
| 1.100–1.649 € | **+12,32 pp** | **5,62–19,01** |
| 1.650–2.299 € | +9,76 pp | 3,98–15,55 |
| 2.300–3.799 € | +5,31 pp | −0,53–11,15 |

<p align="center">
  <img src="figures/final_marginal_differences.png" alt="Diferencias ajustadas en puntos porcentuales respecto al grupo de mayores ingresos" width="90%">
</p>

La mayor diferencia estimada se observa en los hogares de 1.100 a 1.649 € mensuales. El intervalo del grupo de 2.300 a 3.799 € incluye el cero; no se puede descartar una diferencia nula con la precisión disponible.

Fuente: [`marginal_contrasts.csv`](results/marginal_contrasts.csv).

---

## Análisis de sensibilidad

Se evalúan cuatro alternativas al modelo principal para examinar la estabilidad de las asociaciones ante decisiones relativas a la población analítica, la forma funcional de la edad y la aproximación al diseño muestral.

| Especificación | n | OR grupo 1 | OR grupo 2 | OR grupo 3 | OR grupo 4 | p global aprox. |
|---|---:|---:|---:|---:|---:|---:|
| Modelo principal | 3.215 | 1,79 | 2,03 | 1,79 | 1,40 | 0,0067 |
| Edad ≥ 18 años | 3.130 | 1,79 | 1,97 | 1,76 | 1,35 | 0,0092 |
| Informantes directos | 2.976 | 1,69 | 2,13 | 1,77 | 1,35 | 0,0038 |
| Edad no lineal (splines naturales) | 3.215 | 1,79 | 2,01 | 1,77 | 1,36 | 0,0060 |
| Diseño con solo ponderaciones | 3.215 | 1,79 | 2,03 | 1,79 | 1,40 | 0,0067 |

Referencia en todos los modelos: hogares con ingresos de 3.800 € o más.

<p align="center">
  <img src="figures/sensitivity_analysis.png" alt="Comparación de odds ratios e intervalos de confianza entre especificaciones alternativas" width="100%">
</p>

Las estimaciones presentan una dirección y magnitud similares entre las especificaciones consideradas. En la variante de solo ponderaciones, los coeficientes son idénticos al mantener los pesos, los predictores y las observaciones; la comparación afecta principalmente a la estimación de la varianza.

Esta estabilidad no elimina el posible sesgo de selección, la confusión residual ni las limitaciones derivadas de la falta de identificadores de conglomerados.

Fuentes: [`sensitivity_results.csv`](results/sensitivity_results.csv), [`sensitivity_global_tests.csv`](results/sensitivity_global_tests.csv).

---

## Control de calidad y datos ausentes

### 1. Auditoría de los microdatos

| Control | Resultado observado |
|---|---:|
| Registros de adultos auditados | 21.641 |
| Variables auditadas | 446 |
| Celdas ausentes registradas | 59.404 (0,62 % aprox.) |
| Duplicados exactos de adultos | 0 |
| Identificadores duplicados de adultos | 0 |
| Pesos ausentes o no positivos | 0 |
| Coincidencia de adultos con hogares | 100 % |

La auditoría inicial describe la estructura y la ausencia de información. Parte de las celdas vacías puede corresponder a filtros y saltos del cuestionario, por lo que su proporción no debe interpretarse directamente como tasa de no respuesta.

Fuente: [`data_quality_audit.csv`](results/data_quality_audit.csv).

### 2. Evaluación de la falta de respuesta

| Variable o criterio | Casos ausentes | Porcentaje muestral |
|---|---:|---:|
| M4, muestra original | 543 / 21.641 | 2,51 % |
| Ingresos, muestra original | 247 / 21.641 | 1,14 % |
| Ingresos, personas con necesidad declarada | 33 / 3.248 | 1,02 % |

Se comparan las características de participantes con y sin ingresos conocidos, así como la falta de respuesta por sexo y categoría de ingresos. Para proporciones pequeñas de ingresos ausentes se utilizan intervalos logit mediante `svyciprop`, evitando límites negativos propios de la aproximación normal.

Los modelos se estiman mediante casos completos. La baja frecuencia de información ausente no demuestra que la ausencia sea aleatoria.

### 3. Escenarios extremos de no respuesta a M4

| Escenario | Proporción ponderada |
|---|---:|
| Todos los no respondientes necesitaron y recibieron toda la atención | 21,03 % |
| Estimación observada | **24,39 %** |
| Todos los no respondientes necesitaron y no recibieron toda la atención | 34,82 % |

Estos escenarios ilustran la sensibilidad potencial de la estimación general a la falta de respuesta. **No son intervalos de confianza, imputaciones ni estimaciones igualmente probables.**

Fuentes: [`missing_data_summary.csv`](results/missing_data_summary.csv), [`missing_data_bounds.csv`](results/missing_data_bounds.csv), [`missing_income_ci_corrected.csv`](results/missing_income_ci_corrected.csv).

### 4. Pruebas automatizadas

El archivo [`tests/test_data_quality.py`](tests/test_data_quality.py) incorpora diez pruebas con `pytest` para comprobar propiedades de esta versión del conjunto de datos y la concordancia entre Python y R.

| Prueba | Finalidad |
|---|---|
| `test_sample_size` | Conservación de registros |
| `test_unique_identifiers` | Unicidad de identificadores |
| `test_household_matching` | Integridad de la unión |
| `test_valid_weights` | Validez de los pesos |
| `test_income_categories` | Codificación de ingresos |
| `test_binary_outcome` | Recodificación de M4 |
| `test_analytical_population` | Criterios de inclusión |
| `test_complete_cases` | Tamaño y eventos de la muestra de modelos |
| `test_weighted_prevalence` | Estabilidad de la estimación general |
| `test_python_r_consistency` | Concordancia de las estimaciones por ingresos |

Salida de la ejecución local realizada el 14 de diciembre de 2026:

```text
collected 10 items
...
10 passed in 1.35s
```

La superación de las pruebas acredita los controles técnicos definidos. No equivale a una validación independiente de las hipótesis, la representatividad o la metodología estadística.

---

## Discusión desde la antropología médica

Los resultados permiten considerar la desigualdad en el acceso a la atención mental como un fenómeno relacionado con las condiciones materiales de vida y con la organización de los servicios sanitarios.

La distribución de motivos declarados destaca la importancia de la disponibilidad asistencial y de la asequibilidad económica. Junto a ellas aparecen dificultades de conciliación, confianza, conocimiento de los recursos y temor al juicio social.

| Dimensión del acceso | Correspondencia exploratoria con M5 |
|---|---|
| Reconocimiento y conocimiento de servicios | Desconocimiento de dónde buscar ayuda |
| Aceptabilidad | Miedo al tratamiento, reacciones sociales, confianza |
| Disponibilidad y organización | Listas de espera, distancia, falta de tiempo |
| Asequibilidad | Imposibilidad de afrontar el coste |
| Adecuación de la asistencia | No evaluada directamente |

El concepto de vulnerabilidad estructural resulta útil para formular preguntas sobre las restricciones de recursos, tiempo y posibilidades de elección, evitando interpretar las necesidades no satisfechas únicamente como decisiones individuales.

La mayor estimación del segundo grupo de ingresos abre preguntas sobre posibles diferencias en acceso a recursos públicos y privados, pero los datos utilizados no permiten identificar estos mecanismos ni atribuir el patrón observado a un umbral de renta concreto.

### Marco conceptual preliminar

```mermaid
flowchart TD
    A[Edad y sexo] --> D[Ingresos del hogar]
    A --> E[Estado de salud mental]
    B[Educación] --> D
    B --> F[Barreras de acceso]
    C[Composición del hogar] --> D
    D --> E
    D --> F
    E --> G[Necesidad percibida - selección]
    F --> G
    E --> H[Necesidades no satisfechas]
    F --> H
    classDef selection fill:#f9edda,stroke:#b7791f,color:#663c0c;
    class G selection;
```

Diagrama hipotético, desarrollado después de la exploración inicial. No demuestra relaciones causales ni identifica por sí mismo un conjunto suficiente de covariables. Condicionar el análisis a la necesidad percibida puede introducir sesgo de selección.

Una futura investigación cualitativa mediante entrevistas y análisis de itinerarios asistenciales podría explorar las experiencias y mecanismos que no pueden observarse directamente con estos microdatos.

---

## Tecnologías utilizadas

| Área | Herramientas y técnicas |
|---|---|
| Programación y procesamiento | Python, Pandas, NumPy |
| Formatos columnares | Apache Parquet, PyArrow |
| Integración de datos | SQL, DuckDB, LEFT JOIN, control de cardinalidad |
| Bioestadística | R, `survey`, regresión logística ponderada |
| Estandarización | `svypredmeans`, `svycontrast` |
| Robustez estadística | Análisis de sensibilidad, splines naturales |
| Calidad de datos | Auditoría, validación de esquemas y pesos, pytest |
| Visualización científica | Matplotlib, ggplot2 |
| Comunicación científica | Quarto, knitr, HTML, PDF vectorial |
| Entorno computacional | `venv`, `requirements.txt`, registro `sessionInfo()` |
| Control de versiones | Git, GitHub |
| Documentación de estudios observacionales | STROBE, evaluación preliminar |
| Citación científica | CITATION.cff, ORCID |

---

## Estructura del repositorio

```text
mind-the-health-gap/
├── data/                          # Local; no se publica
│   ├── raw/                       # Microdatos originales
│   └── processed/                 # Datos individuales derivados
├── docs/
│   ├── dr_ESdEadulto_2025.xlsx
│   ├── dr_ESdEhogar_2025.xlsx
│   ├── Leeme_adulto.txt
│   ├── Leeme_hogar.txt
│   ├── methodology.md
│   ├── strobe_checklist.md
│   └── r_session_info.txt
├── figures/
│   ├── income_inequalities.png
│   ├── income_inequalities.svg
│   ├── adjusted_probabilities.png
│   ├── final_adjusted_probabilities.png
│   ├── final_adjusted_probabilities.pdf
│   ├── final_marginal_differences.png
│   ├── final_marginal_differences.pdf
│   └── sensitivity_analysis.png
├── report/
│   ├── report.qmd
│   └── report.html
├── results/                       # 20 CSV de resultados agregados
├── scripts/                       # 12 scripts numerados
├── sql/
│   └── 01_join_adults_households.sql
├── tests/
│   └── test_data_quality.py
├── .gitignore
├── CITATION.cff
├── LICENSE
├── README.md
└── requirements.txt
```

Los directorios `data/raw/` y `data/processed/`, el entorno virtual y los archivos temporales se excluyen del control de versiones. Se mantiene una separación explícita entre fuentes de datos, procedimientos de análisis y resultados agregados.

---

## Scripts del proyecto

| Script | Función |
|---|---|
| [`01_data_audit.py`](scripts/01_data_audit.py) | Auditoría de dimensiones, duplicados, ausencias y pesos |
| [`02_weighted_descriptive.py`](scripts/02_weighted_descriptive.py) | Descripción ponderada y motivos de necesidades no satisfechas |
| [`03_integrate_households.py`](scripts/03_integrate_households.py) | Preparación e integración de adultos y hogares con DuckDB |
| [`04_income_inequalities.py`](scripts/04_income_inequalities.py) | Desigualdades económicas y visualización descriptiva |
| [`05_prepare_r.py`](scripts/05_prepare_r.py) | Exportación del fichero analítico para R |
| [`06_survey_estimates.R`](scripts/06_survey_estimates.R) | Diseño aproximado y estimaciones ponderadas |
| [`07_logistic_regression.R`](scripts/07_logistic_regression.R) | Modelos logísticos y contraste global |
| [`08_adjusted_probabilities.R`](scripts/08_adjusted_probabilities.R) | Probabilidades estandarizadas y diferencias ajustadas |
| [`09_sensitivity_analysis.R`](scripts/09_sensitivity_analysis.R) | Evaluación de especificaciones alternativas |
| [`10_missing_data_analysis.R`](scripts/10_missing_data_analysis.R) | No respuesta, análisis de casos completos y escenarios extremos |
| [`11_final_figures.R`](scripts/11_final_figures.R) | Figuras científicas finales en PNG y PDF |
| [`12_participant_characteristics.R`](scripts/12_participant_characteristics.R) | Tabla descriptiva de la población analítica |

La consulta [`01_join_adults_households.sql`](sql/01_join_adults_households.sql) documenta la integración relacional de las fuentes.

---

## Reproducibilidad y entorno computacional

### 1. Obtener el repositorio

```bash
git clone https://github.com/FuentesAntro/mind-the-health-gap.git
cd mind-the-health-gap
```

Si el repositorio está en modo privado, se requiere acceso autorizado. Todas las rutas de los comandos siguientes se interpretan desde la raíz del proyecto.

### 2. Obtener los microdatos oficiales

Descargar los ficheros de adultos y hogares de la ESdE 2025 desde el portal oficial. Crear los directorios locales y colocar los archivos con sus nombres originales:

```text
data/raw/md_ESdEadulto_2025.parquet
data/raw/md_ESdEhogar_2025.txt
```

El fichero de hogar en Parquet también está disponible en la distribución oficial, pero el procedimiento de integración documentado utiliza el TXT de ancho fijo. Los archivos individuales derivados se generan en `data/processed/`.

### 3. Preparar el entorno Python

El entorno original se ejecutó en Windows con Python 3.14.6. Se proporciona [`requirements.txt`](requirements.txt) como registro de las dependencias de desarrollo.

En PowerShell:

```powershell
New-Item -ItemType Directory -Force data/raw,data/processed,results,figures | Out-Null
python -m venv .venv
.\.venv\Scripts\python.exe -m pip install -r requirements.txt
```

Ejecutar los cinco scripts en orden:

```powershell
.\.venv\Scripts\python.exe scripts/01_data_audit.py
.\.venv\Scripts\python.exe scripts/02_weighted_descriptive.py
.\.venv\Scripts\python.exe scripts/03_integrate_households.py
.\.venv\Scripts\python.exe scripts/04_income_inequalities.py
.\.venv\Scripts\python.exe scripts/05_prepare_r.py
```

### 4. Preparar el entorno R

Consultar [`docs/r_session_info.txt`](docs/r_session_info.txt) para identificar las versiones de R y de los paquetes registrados. Como preparación inicial, desde RStudio:

```r
install.packages(c("survey", "dplyr", "ggplot2", "knitr", "rmarkdown", "quarto"))
```

Situar el directorio de trabajo en la raíz del repositorio. Ejecutar:

```r
source("scripts/06_survey_estimates.R")
source("scripts/07_logistic_regression.R")
source("scripts/08_adjusted_probabilities.R")
source("scripts/09_sensitivity_analysis.R")
source("scripts/10_missing_data_analysis.R")
source("scripts/11_final_figures.R")
source("scripts/12_participant_characteristics.R")
```

Algunos scripts llaman a los anteriores mediante `source()`, por lo que pueden volver a mostrar las estimaciones ya calculadas. Las salidas derivadas pueden sobrescribirse al repetir el análisis.

### 5. Ejecutar las pruebas automatizadas

Después de generar las bases integradas y los resultados de Python y R:

```powershell
.\.venv\Scripts\python.exe -m pytest tests/ -v
```

Resultado observado en el entorno original: `10 passed`.

Las pruebas requieren los microdatos locales y los resultados generados; no pueden ejecutarse únicamente con un clon sin datos.

### 6. Generar el informe científico

Con Quarto instalado y los resultados disponibles, desde RStudio:

```r
quarto::quarto_render("report/report.qmd")
```

Se genera `report/report.html`. El informe utiliza CSV agregados y figuras existentes, por lo que su renderización no requiere los microdatos individuales.

El informe HTML incluye los recursos gráficos. Para consultarlo desde GitHub, descargarlo y abrirlo en el navegador.

### 7. Estado de reproducibilidad

| Componente | Estado |
|---|---|
| Ejecución local de los doce scripts | Comprobada durante el desarrollo |
| Integración de adultos y hogares | Comprobada |
| Concordancia Python–R | Comprobada mediante pytest |
| Diez pruebas automatizadas | Superadas localmente |
| Generación del informe Quarto | Comprobada localmente |
| Dependencias Python | Registradas mediante `pip freeze` |
| Entorno R | Registrado mediante `sessionInfo()` |
| Restauración exacta de dependencias R | Pendiente; no se incluye un archivo de bloqueo |
| Reproducción integral desde un clon y entorno limpio | Pendiente de comprobación |
| Evaluación formal completa de STROBE | Pendiente |
| Validación científica independiente | Pendiente |
| Archivado del software con DOI | Publicado en Zenodo: [v1.0.0](https://doi.org/10.5281/zenodo.25191742) |

Estas instrucciones documentan el procedimiento empleado. La reconstrucción completa del entorno en otro equipo todavía no ha sido verificada.

---

## Fuentes de datos

| Fuente | Información utilizada |
|---|---|
| INE / Ministerio de Sanidad — ESdE 2025, adultos | Necesidad y acceso a atención mental, características individuales y pesos |
| INE / Ministerio de Sanidad — ESdE 2025, hogares | Ingresos, composición y estrato del hogar |
| Diseños de registro oficiales | Posiciones, tipos, categorías y códigos |
| Documentación oficial de los ficheros | Formatos y organización de los microdatos |

### Documentación y enlaces de referencia

- [INE — Instituto Nacional de Estadística](https://www.ine.es/)
- [Ministerio de Sanidad — Encuesta de Salud de España 2025](https://www.sanidad.gob.es/estadEstudios/estadisticas/encuestaSaludEspana/home_2025.htm)
- [Diseño de registro del fichero de adultos](docs/dr_ESdEadulto_2025.xlsx)
- [Diseño de registro del fichero de hogares](docs/dr_ESdEhogar_2025.xlsx)
- [Metodología del proyecto](docs/methodology.md)
- [Condiciones de reutilización del INE](https://www.ine.es/aviso_legal/)

Los datos individuales no se redistribuyen a través de este repositorio. Se deben descargar directamente de sus proveedores oficiales y utilizar conforme a sus condiciones de acceso y reutilización.

---

## Limitaciones

### Diseño e inferencia

- El carácter transversal impide establecer el orden temporal de las relaciones y sus efectos causales.
- La selección de personas con necesidad percibida puede introducir sesgo de selección.
- El diseño muestral multietápico original no se reconstruye por completo; la inferencia es aproximada.
- Las pruebas de sensibilidad no sustituyen la disponibilidad de los identificadores de conglomerados.
- Las comparaciones individuales son exploratorias y no incorporan ajuste por multiplicidad.

### Medición y variables

- La necesidad de atención y su satisfacción se basan en respuestas declaradas, no en diagnósticos clínicos ni historias asistenciales.
- Los ingresos son categóricos, del conjunto del hogar y no equivalizados.
- El modelo no incluye todos los determinantes posibles de la desigualdad: educación, empleo, gravedad de la necesidad o diferencias territoriales, entre otros.
- La información ausente y las respuestas de informantes sustitutos pueden afectar a las estimaciones.
- Los motivos declarados de falta de atención no identifican por sí solos mecanismos causales ni permiten distinguir adecuadamente itinerarios públicos y privados.

### Alcance

No se puede interpretar este estudio como una evaluación de la eficacia clínica de los servicios, un diagnóstico de la población ni una comparación temporal directa con las encuestas de 2014 y 2020.

---

## Próximas líneas de desarrollo

- Verificación integral desde un clon y entorno limpio.
- Completar la evaluación STROBE, confirmar los detalles del diseño muestral y documentar las condiciones de reutilización.
- Explorar la influencia del nivel educativo, situación laboral, composición familiar y diferencias territoriales.
- Estudiar medidas de posición socioeconómica más precisas si los datos lo permiten.
- Ampliar la discusión de los mecanismos de acceso mediante investigación cualitativa.
- Mantener la trazabilidad de futuras versiones respecto a la versión v1.0.0 archivada en Zenodo.

Estas propuestas representan posibles ampliaciones, no análisis ya realizados.

---

## Ciencia abierta

El proyecto incorpora documentación metodológica, código fuente, registro de dependencias, resultados agregados y pruebas automatizadas. La finalidad es facilitar la trazabilidad de las decisiones y la revisión de los análisis, respetando las condiciones de reutilización de las fuentes y evitando redistribuir registros individuales.

### Registro científico del software

| Información | Detalle |
|---|---|
| Tipo de recurso | Software de investigación |
| Título | Mind the Health Gap: Socioeconomic inequalities in unmet mental healthcare needs in Spain |
| Versión archivada | v1.0.0 |
| Fecha de publicación | 14 de diciembre de 2026 |
| Repositorio científico | Zenodo |
| Licencia del código original | MIT |
| Autor | Antonio Fuentes Moreno |
| DOI de la versión | [10.5281/zenodo.25191742](https://doi.org/10.5281/zenodo.25191742) |

<p align="center">
  <a href="https://doi.org/10.5281/zenodo.25191742">
    <img src="https://zenodo.org/badge/DOI/10.5281/zenodo.25191742.svg" alt="DOI del software de investigación">
  </a>
</p>

La versión v1.0.0 fue archivada mediante la integración de GitHub con Zenodo. El DOI identifica la versión depositada, no necesariamente el contenido más reciente de la rama `main`. Las modificaciones posteriores de GitHub no alteran automáticamente el archivo preservado.

- [Registro de la versión en Zenodo](https://doi.org/10.5281/zenodo.25191742)
- [Release v1.0.0 en GitHub](https://github.com/FuentesAntro/mind-the-health-gap/releases/tag/v1.0.0)

### Documentación científica

| Recurso | Contenido |
|---|---|
| [`report/report.qmd`](report/report.qmd) | Informe científico editable en inglés |
| [`report/report.html`](report/report.html) | Informe renderizado |
| [`docs/methodology.md`](docs/methodology.md) | Variables, estrategia analítica y marco conceptual |
| [`docs/strobe_checklist.md`](docs/strobe_checklist.md) | Autoevaluación preliminar de presentación observacional |
| [`CITATION.cff`](CITATION.cff) | Metadatos de citación del software |

### Transparencia del proceso

El análisis tiene carácter exploratorio. Las decisiones metodológicas se refinaron después de la exploración inicial y no forman parte de un protocolo prerregistrado.

Se ha utilizado IA generativa como apoyo al desarrollo de código, la documentación y la redacción científica. La revisión de los procedimientos, la comprobación de los resultados y su interpretación corresponden al autor.

La evaluación STROBE es preliminar y no equivale a una certificación. El depósito del software en Zenodo facilita su preservación y citación, pero no implica revisión científica por pares ni validación independiente de los resultados.

---

## Cómo citar este proyecto

Para citar el software, se recomienda utilizar la versión archivada en Zenodo y su DOI. El repositorio incluye también un archivo [`CITATION.cff`](CITATION.cff) con los metadatos de citación.

### Referencia bibliográfica (APA 7)

Fuentes Moreno, A. (2026). *Mind the Health Gap: Socioeconomic inequalities in unmet mental healthcare needs in Spain* (Version 1.0.0) [Computer software]. Zenodo. https://doi.org/10.5281/zenodo.25191742

### BibTeX

```bibtex
@software{fuentes_moreno_2026_mind_health_gap,
  author    = {Fuentes Moreno, Antonio},
  title     = {{Mind the Health Gap}: Socioeconomic inequalities in unmet mental healthcare needs in Spain},
  year      = {2026},
  version   = {1.0.0},
  publisher = {Zenodo},
  doi       = {10.5281/zenodo.25191742},
  url       = {https://doi.org/10.5281/zenodo.25191742}
}
```

La referencia corresponde a la versión v1.0.0 preservada. Si se utiliza código posterior a dicha versión, conviene identificar también el commit o la versión consultados. Los microdatos y documentos oficiales deben citarse adicionalmente conforme a las indicaciones de sus proveedores.

---

## Referencias bibliográficas

- Instituto Nacional de Estadística y Ministerio de Sanidad. *Encuesta de Salud de España 2025*. [Documentación oficial](https://www.sanidad.gob.es/estadEstudios/estadisticas/encuestaSaludEspana/home_2025.htm).
- Urbanos-Garrido, R. M., & Agúndez, L. (2025). Therapy, pills and unmet needs for financial reasons: socioeconomic inequalities and inequities in access to mental health care in Spain 2014–2020. *Applied Health Economics and Health Policy, 23*, 885–903. [DOI](https://doi.org/10.1007/s40258-025-00961-0).
- Levesque, J.-F., Harris, M. F., & Russell, G. (2013). Patient-centred access to health care: conceptualising access at the interface of health systems and populations. *International Journal for Equity in Health, 12*, 18. [DOI](https://doi.org/10.1186/1475-9276-12-18).
- Quesada, J., Hart, L. K., & Bourgois, P. (2011). Structural vulnerability and health: Latino migrant laborers in the United States. *Medical Anthropology, 30*(4), 339–362. [Artículo](https://pubmed.ncbi.nlm.nih.gov/21777121/).
- Hernán, M. A., Hernández-Díaz, S., & Robins, J. M. (2004). A structural approach to selection bias. *Epidemiology, 15*(5), 615–625. [DOI](https://doi.org/10.1097/01.ede.0000135174.63482.43).
- STROBE Initiative. [Checklist for cross-sectional observational studies](https://www.strobe-statement.org/checklists/).

Selección de referencias de partida utilizada en el informe científico, no una revisión sistemática de la literatura.

---

## Licencia y atribución

### Código original

El código original del proyecto se distribuye bajo licencia MIT. Véase [`LICENSE`](LICENSE).

### Datos y documentación de terceros

Los microdatos y los diseños de registro de la ESdE conservan las condiciones de uso y reutilización de sus proveedores. La licencia MIT no se extiende a dichos materiales.

### Resultados derivados

Las tablas, figuras y estimaciones estadísticas son elaboraciones propias a partir de los microdatos de la ESdE 2025. Se reconoce la contribución del INE y del Ministerio de Sanidad como responsables de la fuente utilizada.

Este proyecto es independiente y no representa una publicación institucional de dichos organismos.

---

## Autor

### Antonio Fuentes Moreno

**Antropología médica · Health Data Analytics · Epidemiología social · Ciencia de datos aplicada**

Graduado en Antropología Social y Cultural por la Universidad de Sevilla y estudiante del Máster en Ciencia de Datos Aplicada a las Ciencias Sociales de la Universidad de Salamanca y la Universidad de Granada.

Interés en la aplicación de métodos computacionales y estadísticos al estudio de los determinantes sociales de la salud, la desigualdad sanitaria y las barreras de acceso a la atención, combinando la perspectiva antropológica con la ingeniería y el análisis de datos.

### Áreas de interés

- Health Data Analytics
- Medical Anthropology
- Social Epidemiology
- Social Determinants of Health
- Health Inequalities
- Biostatistics
- Data Quality
- Reproducible Research
- Open Science

### Perfiles profesionales y científicos

[![GitHub](https://img.shields.io/badge/GitHub-FuentesAntro-181717?logo=github&logoColor=white)](https://github.com/FuentesAntro)
[![LinkedIn](https://img.shields.io/badge/LinkedIn-Antonio%20Fuentes-0A66C2?logo=linkedin&logoColor=white)](https://www.linkedin.com/in/antonio-fuentes-moreno-9a08341a5/)
[![ORCID](https://img.shields.io/badge/ORCID-0009--0006--1203--1797-A6CE39?logo=orcid&logoColor=white)](https://orcid.org/0009-0006-1203-1797)
[![Zenodo](https://img.shields.io/badge/Zenodo-Research%20Software-1682D4)](https://doi.org/10.5281/zenodo.25191742)

---

<p align="center">
  <strong>Health Data Analytics · Medical Anthropology · Social Epidemiology · Open Science</strong>
</p>
<p align="center">España · 2026</p>
