-- KPI

-- Ventas totales
SELECT
    ROUND(SUM(total_amount)::numeric, 2) AS ventas_totales
FROM northwind_olap.fact_sales;


-- Total de pedidos
SELECT
    COUNT(DISTINCT order_id) AS total_pedidos
FROM northwind_olap.fact_sales;


-- Ticket promedio
SELECT
    ROUND(
        (SUM(total_amount)/COUNT(DISTINCT order_id))::numeric, 2) AS ticket_promedio
FROM northwind_olap.fact_sales;


-- Clientes recurrentes
WITH pedidos AS (
    SELECT
        customer_id,
        COUNT(DISTINCT order_id) AS cantidad_pedidos
    FROM northwind_olap.fact_sales
    GROUP BY customer_id
)
SELECT
    ROUND(100.0*COUNT(*) FILTER (WHERE cantidad_pedidos>1)/COUNT(*), 1) AS pct_recurrentes
FROM pedidos;