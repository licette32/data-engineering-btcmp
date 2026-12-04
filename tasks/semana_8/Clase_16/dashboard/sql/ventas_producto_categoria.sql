-- productos y categorías

-- Ventas por categoría y producto
SELECT
    p.category_name,
    p.product_name,
    SUM(f.total_amount) AS ventas
FROM northwind_olap.fact_sales f
JOIN northwind_olap.dim_product p
    ON f.product_id = p.product_id
GROUP BY
    p.category_name,
    p.product_name;


-- Ventas por categoría y año
SELECT
    p.category_name,
    EXTRACT(YEAR FROM f.order_date)::integer AS anio,
    ROUND(SUM(f.total_amount)::numeric, 2) AS ventas
FROM northwind_olap.fact_sales f
JOIN northwind_olap.dim_product p
    ON f.product_id = p.product_id
GROUP BY
    p.category_name,
    EXTRACT(YEAR FROM f.order_date)
ORDER BY
    p.category_name,
    anio;


