-- =========================================================
-- PROYECTO CAPSTONE - ANÁLISIS EXPLORATORIO DE DATOS
-- Base de datos: capstone_project
-- =========================================================


-- ---------------------------------------------------------
-- 1. LIMPIEZA Y CONTROL DE VALORES NULOS
-- ---------------------------------------------------------

-- Identificamos pedidos que tienen una fecha nula.
-- Esto permite detectar información crítica faltante
-- antes de utilizar las fechas en los análisis.

SELECT *
FROM pedidos
WHERE fecha_pedido IS NULL;


-- Reemplazamos temporalmente los valores nulos mediante COALESCE.
-- De esta forma evitamos que un dato faltante impida
-- interpretar correctamente el conjunto de resultados.

SELECT
    id_pedido,
    id_cliente,
    id_producto,
    cantidad,
    COALESCE(fecha_pedido, '1900-01-01') AS fecha_pedido_limpia
FROM pedidos;


-- ---------------------------------------------------------
-- 2. TOP 5 CLIENTES POR GASTO TOTAL
-- ---------------------------------------------------------

-- Identificamos los clientes que generan mayor facturación.
-- Este análisis permite detectar clientes de alto valor
-- para desarrollar estrategias de fidelización.

SELECT
    c.nombre,
    SUM(p.cantidad * pr.precio) AS gasto_total
FROM clientes c
JOIN pedidos p
    ON c.id_cliente = p.id_cliente
JOIN productos pr
    ON p.id_producto = pr.id_producto
GROUP BY c.id_cliente, c.nombre
ORDER BY gasto_total DESC
LIMIT 5;


-- ---------------------------------------------------------
-- 3. VENTAS TOTALES POR MES
-- ---------------------------------------------------------

-- Analizamos la evolución mensual de las ventas.
-- Esto permite identificar períodos de mayor facturación
-- y posibles tendencias en el comportamiento comercial.

SELECT
    DATE_TRUNC('month', p.fecha_pedido) AS mes,
    SUM(p.cantidad * pr.precio) AS ventas_totales
FROM pedidos p
JOIN productos pr
    ON p.id_producto = pr.id_producto
WHERE p.fecha_pedido IS NOT NULL
GROUP BY DATE_TRUNC('month', p.fecha_pedido)
ORDER BY mes;


-- ---------------------------------------------------------
-- 4. TRES PRODUCTOS MENOS VENDIDOS
-- ---------------------------------------------------------

-- Identificamos los productos con menor cantidad de unidades vendidas.
-- Esto permite detectar productos de baja rotación
-- y evaluar posibles acciones comerciales.

SELECT
    pr.nombre_producto,
    COALESCE(SUM(p.cantidad), 0) AS unidades_vendidas
FROM productos pr
LEFT JOIN pedidos p
    ON pr.id_producto = p.id_producto
GROUP BY pr.id_producto, pr.nombre_producto
ORDER BY unidades_vendidas ASC
LIMIT 3;


-- ---------------------------------------------------------
-- 5. RANKING DE CATEGORÍAS POR VENTAS
-- ---------------------------------------------------------

-- Comparamos las categorías según la facturación generada.
-- El ranking permite identificar qué categorías tienen
-- mayor impacto económico dentro del negocio.

SELECT
    pr.categoria,
    SUM(p.cantidad * pr.precio) AS ventas_totales,
    RANK() OVER (
        ORDER BY SUM(p.cantidad * pr.precio) DESC
    ) AS ranking
FROM pedidos p
JOIN productos pr
    ON p.id_producto = pr.id_producto
GROUP BY pr.categoria
ORDER BY ranking;
