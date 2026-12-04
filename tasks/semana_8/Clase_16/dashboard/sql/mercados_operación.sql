-- mercados y operación


-- Ventas por país
SELECT
    CASE c.country
        WHEN 'Argentina'   THEN 'AR' WHEN 'Austria'  THEN 'AT'
        WHEN 'Belgium'     THEN 'BE' WHEN 'Brazil'   THEN 'BR'
        WHEN 'Canada'      THEN 'CA' WHEN 'Denmark'  THEN 'DK'
        WHEN 'Finland'     THEN 'FI' WHEN 'France'   THEN 'FR'
        WHEN 'Germany'     THEN 'DE' WHEN 'Ireland'  THEN 'IE'
        WHEN 'Italy'       THEN 'IT' WHEN 'Mexico'   THEN 'MX'
        WHEN 'Norway'      THEN 'NO' WHEN 'Poland'   THEN 'PL'
        WHEN 'Portugal'    THEN 'PT' WHEN 'Spain'    THEN 'ES'
        WHEN 'Sweden'      THEN 'SE' WHEN 'Switzerland' THEN 'CH'
        WHEN 'UK'          THEN 'GB' WHEN 'USA'      THEN 'US'
        WHEN 'Venezuela'   THEN 'VE'
        ELSE 'REVISAR'
    END AS pais,
    SUM(f.total_amount) AS ventas
FROM northwind_olap.fact_sales f
JOIN northwind_olap.dim_customer c
    ON f.customer_id = c.customer_id
GROUP BY 1
ORDER BY ventas DESC;


-- Ventas por transportista
SELECT
    s.shipper_name,
    SUM(f.total_amount) AS ventas
FROM northwind_olap.fact_sales f
JOIN northwind_olap.dim_shipper s
    ON f.shipper_id = s.shipper_id
GROUP BY s.shipper_name
ORDER BY ventas DESC;


