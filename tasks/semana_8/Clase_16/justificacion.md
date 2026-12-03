# Semana 8 - Clase 16 - Tarea

## Análisis: ¿captar clientes se traduce en ventas?

**Pregunta de negocio:** ¿el crecimiento de las ventas de Northwind está relacionado con la incorporación de nuevos clientes?

**Indicadores:** clientes nuevos por mes (según la fecha de su primera compra) y ventas mensuales (`SUM(total_amount)`).

**Fuente:** `northwind_olap.fact_sales`. 
Cada fila representa una línea de pedido y `total_amount` corresponde a `quantity * unit_price * (1 - discount)`, por lo que sumar este campo permite obtener las ventas sin duplicar importes.

**Alcance:** pedidos registrados entre el 4/7/1996 y el 6/5/1998. Julio de 1996 y mayo de 1998 son meses parciales.

**Cálculo:**
1. Obtuve la primera fecha de compra de cada cliente mediante `MIN(order_date)`, para contarlo una sola vez.
2. Agrupé las primeras compras por mes con `DATE_TRUNC()` y conté los clientes nuevos.
3. Calculé las ventas mensuales y las relacioné con los clientes nuevos mediante un `LEFT JOIN`. Los meses sin nuevas incorporaciones quedan registrados con valor 0.

**Visualización:** gráfico combinado con doble eje. Las barras representan los clientes nuevos y la línea, las ventas mensuales. Utilicé ejes separados porque las escalas son diferentes y, con un único eje, las barras quedarían prácticamente aplastadas.

**Interpretación:** julio del ´96 fue el mes con mayor incorporación de clientes, con 20 nuevos. Desde mediados del ´97 la captación disminuyó y pasó a registrar apenas 1 o 2 clientes nuevos por mes. El acumulado llegó a 89 clientes, frente a los 91 registrados en `customers`; los otros 2 nunca realizaron pedidos.

En cambio, las ventas continuaron creciendo y se aceleraron desde fines de 1997 hasta abril de 1998. Esto muestra que el crecimiento de las ventas no estuvo acompañado por un aumento en la incorporación de clientes. Podría estar relacionado con una mayor actividad de los clientes existentes, aunque sería necesario analizar sus compras para confirmarlo.

Mayo de 1998 muestra una caída pero solo cuenta con datos hasta el día 6, por lo que no es comparable con los meses completos.

**Limitaciones y próximo paso:** este análisis permite comparar la evolución de ambas variables aunque no explica qué factores impulsaron las ventas. Sería útil analizar la cantidad de pedidos por cliente, el ticket promedio y las ventas de clientes nuevos y recurrentes.

## Análisis complementarios

- **Clientes nuevos por mes y acumulado:** gráfico combinado para observar la captación mensual y su evolución acumulada.
- **Ventas mensuales:** gráfico de líneas para visualizar la evolución de las ventas durante el período analizado, teniendo en cuenta los meses parciales.