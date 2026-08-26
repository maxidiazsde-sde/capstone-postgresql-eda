# Proyecto Capstone - Análisis Exploratorio de Datos en PostgreSQL

## Descripción del proyecto

Este proyecto simula el trabajo de un analista de datos dentro de una empresa de comercio electrónico.

El objetivo es analizar información de clientes, productos y pedidos para obtener información útil para la toma de decisiones comerciales.

A través de PostgreSQL se realiza la preparación de los datos, el control de valores nulos y diferentes consultas de análisis para identificar clientes de alto valor, evolución de ventas, productos de baja rotación y rendimiento por categoría.

---

## Problema de negocio

La empresa necesita comprender mejor el comportamiento de sus ventas para tomar decisiones comerciales basadas en datos.

Entre las principales preguntas de negocio se encuentran:

- ¿Qué clientes generan mayor facturación?
- ¿Cómo evolucionan las ventas a lo largo del tiempo?
- ¿Qué productos tienen menor rotación?
- ¿Qué categorías generan mayores ingresos?

Responder estas preguntas permite orientar estrategias de fidelización, promociones, gestión de stock y planificación comercial.

---

## Dataset

El proyecto utiliza un dataset generado para este ejercicio compuesto por tres tablas:

### Clientes

Contiene información básica de los clientes:

- ID del cliente
- Nombre
- Email
- Fecha de registro

### Productos

Contiene información de los productos:

- ID del producto
- Nombre del producto
- Categoría
- Precio
- Stock

### Pedidos

Contiene información de las compras:

- ID del pedido
- ID del cliente
- ID del producto
- Cantidad
- Fecha del pedido

---

## Limpieza de datos

Durante la preparación de los datos se verificaron valores nulos en columnas críticas.

Se utilizó `COALESCE` para gestionar valores faltantes en las fechas de los pedidos.

También se definieron tipos de datos adecuados:

- `DATE` para fechas.
- `NUMERIC(10,2)` para precios.
- `INTEGER` para cantidades y stock.
- `VARCHAR` para nombres, emails y categorías.

Además, se utilizaron restricciones `PRIMARY KEY`, `FOREIGN KEY`, `UNIQUE`, `NOT NULL` y `CHECK` para mantener la integridad de los datos.

---

## Análisis realizado

El análisis incluye cuatro consultas principales.

### 1. Top 5 clientes por gasto total

Permite identificar los clientes que generan mayor facturación.

Este resultado puede utilizarse para desarrollar estrategias de fidelización y beneficios para los clientes de mayor valor.

### 2. Ventas totales por mes

Permite analizar la evolución de la facturación a través del tiempo.

Esto puede ayudar a detectar períodos de mayor actividad comercial y planificar futuras campañas.

### 3. Tres productos menos vendidos

Permite identificar productos con baja rotación.

Esta información puede utilizarse para revisar precios, promociones, disponibilidad o decisiones relacionadas con el stock.

### 4. Ranking de categorías

Se utiliza la función `RANK()` para ordenar las categorías según las ventas generadas.

Esto permite conocer qué categorías tienen mayor impacto económico y cuáles necesitan mayor atención comercial.

---

## Hallazgos principales

El análisis permite identificar diferencias importantes entre los clientes, productos y categorías.

Los clientes con mayor gasto representan un segmento de alto valor para el negocio, por lo que podrían ser considerados para estrategias de fidelización.

El análisis mensual permite observar cómo varía la facturación durante el período estudiado y puede servir como base para futuras decisiones comerciales.

Los productos con menor cantidad de unidades vendidas representan oportunidades para revisar estrategias de promoción, precio o gestión de inventario.

Finalmente, el ranking por categoría permite identificar las áreas de productos que generan mayor facturación y facilita la priorización de recursos comerciales.

---

## Tecnologías utilizadas

- PostgreSQL
- SQL
- pgAdmin
- GitHub

---

## Estructura del repositorio

```text
capstone_project/
│
├── estructura.sql
├── analisis.sql
└── README.md
