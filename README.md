<div align="center">

# DATA & CLOUD BOOTCAMP · DEVLIGHTS 5.0


[![PostgreSQL](https://img.shields.io/badge/PostgreSQL-15+-4F8EF7?style=for-the-badge&logo=postgresql&logoColor=white)](https://www.postgresql.org/)
[![SQL](https://img.shields.io/badge/SQL-Analítico-8E6CEF?style=for-the-badge)](https://www.postgresql.org/docs/)
[![Docker](https://img.shields.io/badge/Docker-Compose-2D6CDF?style=for-the-badge&logo=docker&logoColor=white)](https://docs.docker.com/compose/)
[![pgAdmin](https://img.shields.io/badge/pgAdmin-4-B794F4?style=for-the-badge&logo=postgresql&logoColor=white)](https://www.pgadmin.org/)
[![Metabase](https://img.shields.io/badge/Metabase-BI-509EE3?style=for-the-badge&logo=metabase&logoColor=white)](https://www.metabase.com/)

</div>

---

## Resumen

Repositorio de seguimiento del bootcamp: clases, laboratorios y prácticas de
bases de datos, SQL y entornos cloud.

El recorrido sigue el camino completo de los datos: modelado y DDL, consultas
y `JOINs`, SQL avanzado, la separación entre OLTP y OLAP, y por último un
modelo estrella (`northwind_olap`) que alimenta un dashboard en Metabase.
Todo corre en local con Docker Compose, sobre el dataset Northwind.

---

## Stack y entorno local

| Servicio | Para qué | Puerto (afuera:adentro) | Acceso |
| --- | --- | --- | --- |
| `postgres-db` | Base de datos | `5433:5432` | — |
| `pg_admin` | Explorar tablas y escribir consultas | `8080:80` | http://localhost:8080 |
| `metabase-app` | Gráficos y dashboards | `4000:3000` | http://localhost:4000 |

Las credenciales se definen en el archivo `.env` (no se versiona).

### Comandos de Control (Docker Compose)
```bash
# Iniciar servicios en segundo plano
docker compose up -d

# Ver estado de los contenedores
docker compose ps

# Ver logs en tiempo real
docker compose logs -f

# Apagar y remover contenedores (conservando volúmenes)
docker compose down

```

---

## 📂 Estructura del Repositorio

| Directorio | Descripción |
| --- | --- |
| `tasks/semana_4/` | Modelado de datos, relaciones (1:1, 1:N, N:N) y DDL en PostgreSQL. |
| `tasks/semana_5/` | Consultas SQL básicas, filtros, funciones agregadas y `GROUP BY`. |
| `tasks/semana_6/` | Base de datos transaccional y `JOINs`. |
| `tasks/semana_7/` | SQL avanzado y OLTP vs OLAP. |
| `tasks/semana_8/` | Modelo estrella (OLAP) y Business Intelligence: dashboards, KPIs y visualización de datos |
---
