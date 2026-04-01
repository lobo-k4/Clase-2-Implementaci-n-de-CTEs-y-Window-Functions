--tarea: SQL avanzado--
-- ============================================
--  PROBLEMA 1: Comparativa de precios
-- ============================================

SELECT 
    nombre,
    categoria,
    precio,
    AVG(precio) OVER (PARTITION BY categoria) AS promedio_categoria,
    CASE 
        WHEN precio > AVG(precio) OVER (PARTITION BY categoria) THEN 'Caro'
        WHEN precio < AVG(precio) OVER (PARTITION BY categoria) THEN 'Barato'
        ELSE 'Promedio'
    END AS estado_precio
FROM productos;


-- ============================================
--  PROBLEMA 2: Ranking de ventas
-- Top 3 productos más vendidos por categoría
-- ============================================

WITH ranking_productos AS (
    SELECT 
        p.nombre,
        p.categoria,
        SUM(v.cantidad) AS total_vendido,
        RANK() OVER (
            PARTITION BY p.categoria 
            ORDER BY SUM(v.cantidad) DESC
        ) AS ranking
    FROM productos p
    JOIN ventas v ON p.id = v.producto_id
    GROUP BY p.nombre, p.categoria
)

SELECT *
FROM ranking_productos
WHERE ranking <= 3;


-- ============================================
--  PROBLEMA 3: Uso de CTE
-- Total de ventas por producto
-- ============================================

WITH total_ventas AS (
    SELECT 
        producto_id,
        SUM(cantidad) AS total_vendido
    FROM ventas
    GROUP BY producto_id
)

SELECT 
    p.nombre,
    p.categoria,
    t.total_vendido
FROM total_ventas t
JOIN productos p ON p.id = t.producto_id;