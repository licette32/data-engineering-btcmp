-- 1ra compra de c/cliente

SELECT customer_id, MIN(order_date) AS primer_pedido
FROM northwind_olap.fact_sales
GROUP BY customer_id
ORDER BY primer_pedido;


-- clientes nuevos por mes

WITH primera_compra AS (
    SELECT customer_id, MIN(order_date) AS primer_pedido
    FROM northwind_olap.fact_sales
    GROUP BY customer_id
)
SELECT DATE_TRUNC('month', primer_pedido)::date AS mes,
       COUNT(*) AS clientes_nuevos
FROM primera_compra
GROUP BY 1
ORDER BY 1;


-- Acumulado (f ventana)

WITH primera_compra AS (
    SELECT customer_id, MIN(order_date) AS primer_pedido
    FROM northwind_olap.fact_sales
    GROUP BY customer_id
),
por_mes AS (
    SELECT DATE_TRUNC('month', primer_pedido)::date AS mes,
           COUNT(*) AS clientes_nuevos
    FROM primera_compra
    GROUP BY 1
)
SELECT mes,
       clientes_nuevos,
       SUM(clientes_nuevos) OVER (ORDER BY mes) AS clientes_acumulados
FROM por_mes
ORDER BY mes;



-- clientes nuevos vs ventas

WITH primera_compra AS (
    SELECT customer_id, MIN(order_date) AS primer_pedido
    FROM northwind_olap.fact_sales
    GROUP BY customer_id
),
nuevos AS (
    SELECT DATE_TRUNC('month', primer_pedido)::date AS mes,
           COUNT(*) AS clientes_nuevos
    FROM primera_compra
    GROUP BY 1
),
ventas AS (
    SELECT DATE_TRUNC('month', order_date)::date AS mes,
           SUM(total_amount) AS total_ventas
    FROM northwind_olap.fact_sales
    GROUP BY 1
)
SELECT v.mes,
       COALESCE(n.clientes_nuevos, 0) AS clientes_nuevos,
       v.total_ventas
FROM ventas v
LEFT JOIN nuevos n ON n.mes = v.mes
ORDER BY v.mes;


