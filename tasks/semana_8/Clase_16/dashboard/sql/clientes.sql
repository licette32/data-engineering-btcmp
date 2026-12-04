-- Clientes

-- pedidos vs. ventas
SELECT
    c.customer_id,
    c.company_name,
    COUNT(DISTINCT f.order_id) AS pedidos,
    SUM(f.total_amount) AS ventas
FROM northwind_olap.fact_sales f
JOIN northwind_olap.dim_customer c
    ON f.customer_id = c.customer_id
GROUP BY
    c.customer_id,
    c.company_name
ORDER BY ventas DESC;


-- Concentración clientes

WITH ventas_cliente AS (
    SELECT
        c.customer_id,
        c.company_name,
        SUM(f.total_amount) AS ventas
    FROM northwind_olap.fact_sales f
    JOIN northwind_olap.dim_customer c
        ON f.customer_id = c.customer_id
    GROUP BY c.customer_id, c.company_name
)
SELECT
    ROW_NUMBER() OVER (ORDER BY ventas DESC, customer_id) AS ranking,
    company_name AS cliente,
    ROUND(ventas::numeric, 2) AS ventas,
    ROUND(100.0*ventas/SUM(ventas) OVER (), 2) AS participacion_pct,
    ROUND(100.0*SUM(ventas) OVER (ORDER BY ventas DESC, customer_id
            ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW)/SUM(ventas) OVER (), 2
    ) AS participacion_acumulada_pct
FROM ventas_cliente
ORDER BY ranking;

