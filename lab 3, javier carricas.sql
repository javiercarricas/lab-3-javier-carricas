-- 1. Subquery: Obtener los nombres de los clientes que han realizado al menos una venta
SELECT nombre
FROM clientes
WHERE cliente_id IN (
    SELECT DISTINCT cliente_id
    FROM ventas
);
 
-- 2. Subquery en la cláusula FROM: Total de compras por cliente y producto en el último mes
SELECT cliente_id, producto_id, SUM(cantidad) AS total_comprado
FROM (
    SELECT v.cliente_id, v.producto_id, v.cantidad
    FROM ventas v
    WHERE v.fecha_venta >= DATE_SUB(CURDATE(), INTERVAL 1 MONTH)
) AS compras
GROUP BY cliente_id, producto_id;
 
-- 3. Subquery en la cláusula WHERE: Clientes que compraron productos de Electrónica
SELECT nombre
FROM clientes
WHERE cliente_id IN (
    SELECT cliente_id
    FROM ventas v
    JOIN productos p ON v.producto_id = p.producto_id
    WHERE p.categoria = 'Electrónica'
);
 
-- 4. Consulta con 1 JOIN usando cliente_id
SELECT c.nombre, v.fecha_venta
FROM clientes c
JOIN ventas v ON c.cliente_id = v.cliente_id;
 
-- 5. Consulta con 2 JOINs mostrando el nombre del cliente
SELECT c.nombre, p.nombre_producto, v.cantidad
FROM clientes c
JOIN ventas v ON c.cliente_id = v.cliente_id
JOIN productos p ON v.producto_id = p.producto_id;
 
-- 6. Consulta con subquery (clientes que compraron en septiembre)
SELECT nombre
FROM clientes
WHERE cliente_id IN (
    SELECT cliente_id
    FROM ventas
    WHERE MONTH(fecha_venta) = 9 AND YEAR(fecha_venta) = 2024
);
 
-- 7. Subquery para obtener el precio promedio de productos vendidos
SELECT AVG(precio) AS precio_promedio
FROM productos
WHERE producto_id IN (
    SELECT DISTINCT producto_id
    FROM ventas
);
 
 