# Northwind - Dashboard comercial

Dashboard armado en Metabase sobre el modelo dimensional `northwind_olap`. Cada tarjeta responde una pregunta de negocio distinta. El objetivo es pasar del modelo a indicadores, exploración y conclusiones.

## Fuente de datos

- Tabla de hechos: `northwind_olap.fact_sales` (una fila = una línea de pedido).
- Dimensiones: `dim_customer`, `dim_product`, `dim_shipper`.
- Métrica de ventas: `total_amount` (= cantidad × precio × (1 − descuento)), la misma en todas las tarjetas, para que los números coincidan.
- Alcance: pedidos del 4/7/1996 al 6/5/1998.

## Validación

El total de ventas (1.265.792,95) coincide en los KPI, el treemap, la tabla dinámica, la dona y la cascada. Hay 830 pedidos y 89 clientes con compras (de 91 registrados).


## Estructura del dashboard

| Pestaña | Análisis |
|---|---|
| Resumen | Ventas, pedidos, ticket promedio, % recurrentes |
| | Clientes nuevos vs. ventas mensuales |
| | Ventas mensuales |
| Clientes | Nuevos y acumulado |
| | Pedidos vs. ventas |
| | Concentración de ventas |
| Productos | Categoría y producto |
| | Categoría y año |
| Mercados | Ventas por país |
| | Ventas por transportista |
| | Impacto de descuentos |


## Hallazgos

- **Captación de clientes:** julio de 1996 fue el pico, con 20 clientes nuevos. Desde mediados de 1997 entran 1 o 2 por mes. El acumulado llega a 89 clientes. Las ventas siguieron creciendo, así que el aumento no vino acompañado de más clientes nuevos. Podría deberse a mayor actividad de los existentes; para confirmarlo habría que separar ventas de clientes nuevos y recurrentes.
- **Clientes recurrentes:** 98,9% de los clientes que compraron hicieron más de un pedido. El cálculo es sobre 89 clientes, no sobre los 91 registrados.
- **Concentración:** hay una relación positiva entre pedidos y ventas. Tres clientes se despegan del resto (QUICK-Stop, Ernst Handel y Save-a-lot Markets) y suman 25,24% de las ventas.
- **Productos:** Côte de Blaye explica por sí solo el 11,17% de las ventas totales. Beverages y Dairy Products suman casi el 40% (21,16% + 18,53%).
- **Categorías por año:** Beverages lidera en 1996 y 1998, y Dairy Products en 1997. Grains/Cereals es la de menor peso en los tres años.
- **Transportistas:** United Package 42,2%, Federal Shipping 30,3%, Speedy Express 27,6%. Mide ventas asociadas a cada transportista, no su desempeño logístico.
- **Descuentos:** redujeron las ventas brutas en unos 88 mil sobre aproximadamente 1,35 millones, alrededor del 6,5% (valor redondeado).
- **Mercados:** las ventas se concentran en Estados Unidos y Alemania.


## Limitaciones

El dashboard no tiene filtros en esta primera versión.


## Estructura de la carpeta

```
dashboard/
├── README.md
├── capturas/
└── sql/
    ├── Validacion_datos.sql        
    ├── KPIs.sql                    
    ├── clientes.sql                
    ├── ventas_producto_categoria.sql   
    ├── mercados_operación.sql      
    └── impacto_descuentos.sql      
```

Las consultas de tendencias (clientes nuevos, acumulado y ventas mensuales) están en la carpeta `clase_16/`.

## Tabla dinámica (sin SQL)

La tabla de ventas por categoría y año se armó con el constructor de consultas, porque Metabase no permite tablas dinámicas sobre SQL nativo:

1. Nueva pregunta → Fact Sales, unida con Dim Product por `product_id`.
2. Resumir: suma de `Total Amount`.
3. Agrupar por `Category Name` y `Order Date` (por año).
4. Visualización: tabla dinámica, con formato condicional de rango de colores en las columnas de años.

## Herramientas

PostgreSQL, Metabase, SQL, Docker Compose.