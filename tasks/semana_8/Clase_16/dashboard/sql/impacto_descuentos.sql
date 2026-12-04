-- impacto de los descuentos


-- alcance de la tabla
SELECT
    'Ventas brutas' AS concepto,
    ROUND(SUM(quantity * unit_price)::numeric, 2) AS monto
FROM northwind_olap.fact_sales

UNION ALL

SELECT
    'Descuentos',
    -ROUND(SUM(quantity * unit_price * discount)::numeric, 2)
FROM northwind_olap.fact_sales

UNION ALL

SELECT
    'Ventas netas',
    ROUND(SUM(total_amount)::numeric, 2)
FROM northwind_olap.fact_sales;



