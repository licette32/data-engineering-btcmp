-- alcance de la tabla

SELECT
    MIN(order_date) AS primera_fecha,
    MAX(order_date) AS ultima_fecha,
    COUNT(*) AS total_lineas,
    COUNT(DISTINCT order_id) AS total_pedidos,
    COUNT(DISTINCT customer_id) AS clientes,
    COUNT(DISTINCT product_id) AS productos,
    COUNT(*) FILTER (WHERE total_amount IS NULL) AS importes_nulos
FROM northwind_olap.fact_sales;


-- paises disponibles

SELECT DISTINCT country
FROM northwind_olap.dim_customer
ORDER BY country;