
-- MIND THE HEALTH GAP
-- Integración de datos sanitarios y socioeconómicos

SELECT
    a.*,
    h.INGRESOS AS income_original,

    CASE
        WHEN h.INGRESOS IN ('01', '02', '03', '04', '05')
        THEN CAST(h.INGRESOS AS INTEGER)
        ELSE NULL
    END AS income_group,

    CAST(h.NADULTOS AS INTEGER) AS household_adults,
    CAST(h.NMENORES AS INTEGER) AS household_children,

    CAST(h.NADULTOS AS INTEGER) +
    CAST(h.NMENORES AS INTEGER) AS household_size,

    h.ESTRATO AS household_stratum,
    h.A7_2a AS selected_adult_order,

    CASE
        WHEN a.M4 = '1' THEN 0
        WHEN a.M4 = '2' THEN 1
        ELSE NULL
    END AS unmet_mental_healthcare,

    CASE
        WHEN h.IDENTHOGAR IS NULL THEN 0
        ELSE 1
    END AS household_matched

FROM adults AS a

LEFT JOIN households AS h
    ON a.IDENTHOGAR = h.IDENTHOGAR
    AND a.CCAA = h.CCAA;
