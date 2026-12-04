--c-01 "que ventas tengo pendientes"
SELECT id_venta, fecha, placa, id_empleado
FROM venta
WHERE estado = 'pendiente'
ORDER BY fecha
--c-02 "Que ya casi no tengo o no tengo"
SELECT nombre, precio, stock
FROM servicio
WHERE stock IS NOT NULL
  AND stock <= 2
ORDER BY stock ASC, nombre
--c-03 "Pagos QR o transferencia"
SELECT id_factura, fecha, forma_pago, total
FROM factura
WHERE forma_pago IN('QR', 'transferencia')
ORDER BY total DESC
-- c-04 "Que autos tiene cada cliente"
SELECT concat_ws(' ', c.nombre, c.apellido) AS nombre, a.placa, m.nombre AS modelo, a.anio, a.color
FROM cliente AS c
INNER JOIN auto AS a
ON c.id_cliente = a.id_dueno
INNER JOIN modelo AS m
ON m.id_modelo = a.id_modelo

-- c-05 "quien atendio cada venta y de que auto"
SELECT v.id_venta, v.fecha, v.estado,
       e.nombre AS empleado,
       a.placa, m.marca, m.nombre AS modelo
FROM venta AS v
INNER JOIN empleado AS e
ON e.id_empleado = v.id_empleado
INNER JOIN auto AS a
ON a.placa = v.placa
INNER JOIN modelo AS m
ON m.id_modelo = a.id_modelo
ORDER BY v.fecha, v.id_venta
-- c-06 "Que servicios y repuestos llevo cada venta"
SELECT v.id_venta,
       s.nombre AS servicio,
       d.cantidad,
       d.precio AS precio_cobrado,
       d.cantidad * d.precio AS subtotal, -- resultado de la linea
       d.fue_pedido
FROM venta AS v
JOIN detalle_servicio AS d 
ON d.id_venta = v.id_venta
JOIN servicio AS s         
ON s.id_servicio = d.id_servicio
ORDER BY v.id_venta, s.nombre
-- c-07 "Autos registrados pero sin venta"
SELECT a.placa, m.marca, m.nombre AS modelo, a.id_dueno
FROM auto AS a
JOIN modelo AS m
ON m.id_modelo = a.id_modelo
LEFT JOIN venta AS v
ON v.placa = a.placa
WHERE v.id_venta IS NULL
-- c-08 "Cuanto pago cada cliente en cada factura"
SELECT f.id_factura, f.fecha,
       c.nombre || ' ' || c.apellido AS cliente,
       a.placa, f.forma_pago, f.total
FROM factura AS f
JOIN venta AS v   
ON v.id_venta = f.id_venta
JOIN auto AS a 
ON a.placa  = v.placa
JOIN cliente AS c 
ON c.id_cliente = a.id_dueno
ORDER BY f.fecha, f.id_factura
-- c-09 "total cobrado con cada forma de pago"
SELECT forma_pago,
       COUNT(*) AS cantidad_facturas,
       SUM(total) AS total_cobrado
FROM factura
GROUP BY forma_pago
ORDER BY total_cobrado DESC
-- c-10 "cuantas ventas atendio cada empleado"
SELECT e.nombre, e.cargo, COUNT(v.id_venta) AS ventas_atendidas
FROM empleado AS e
LEFT JOIN venta AS v
ON v.id_empleado = e.id_empleado
GROUP BY e.id_empleado, e.nombre, e.cargo
ORDER BY ventas_atendidas DESC
-- c-11 "que categoria me deja mas plata?"
SELECT cat.nombre AS categoria,
       SUM(d.cantidad) AS unidades_vendidas,
       SUM(d.cantidad * d.precio) AS ingreso
FROM categoria AS cat
JOIN servicio AS s    
ON s.id_categoria = cat.id_categoria
JOIN detalle_servicio AS d 
ON d.id_servicio  = s.id_servicio
GROUP BY cat.id_categoria
ORDER BY ingreso DESC
-- c-12 "Que autos vinieron mas de una vez"
SELECT a.placa, m.marca, m.nombre AS modelo, COUNT(v.id_venta) AS visitas
FROM auto AS a
JOIN modelo AS m 
ON m.id_modelo = a.id_modelo
JOIN venta AS v
ON v.placa = a.placa
GROUP BY a.placa, m.marca, m.nombre
HAVING COUNT(v.id_venta) > 1
ORDER BY visitas DESC
-- c-13 "que servicios son mas caros que el promedio"
SELECT nombre, precio
FROM servicio
WHERE precio > (SELECT AVG(precio) FROM servicio)
ORDER BY precio DESC
-- c-14 "Cuantas facturas grande, medianas y chicas tengo?"
SELECT t.categoria, COUNT(*) AS cantidad_facturas
FROM (SELECT id_factura,
           CASE WHEN total >= 500 THEN 'grande'
                WHEN total >= 300  THEN 'mediana'
                ELSE 'chica'
           END AS categoria
    FROM factura)AS t
GROUP BY t.categoria
ORDER BY cantidad_facturas DESC
