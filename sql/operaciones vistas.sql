-- REGISTRAR UNA NUEVA VENTA
-- PASO 1: Registrar una nueva venta
INSERT INTO venta (fecha, estado, adelanto, id_empleado, placa)
VALUES (CURRENT_DATE, 'pendiente', 0, 1, '3821-KLM');
-- PASO 2: Consultar el ID de la venta recién registrada
SELECT *
FROM venta
ORDER BY id_venta DESC
LIMIT 1;
-- PASO 3: Registrar el servicio en esa venta
INSERT INTO detalle_servicio
    (precio, id_venta, id_servicio, cantidad, fue_pedido)
VALUES
    (90.00, 23, 14, 1, FALSE);
-- PASO 4: Verificar que la venta y su servicio estén registrados
SELECT
    v.id_venta,
    v.fecha,
    v.estado,
    a.placa,
    s.nombre AS servicio,
    d.precio,
    d.cantidad
FROM venta AS v
JOIN auto AS a ON a.placa = v.placa
JOIN detalle_servicio AS d ON d.id_venta = v.id_venta
JOIN servicio AS s ON s.id_servicio = d.id_servicio
WHERE v.id_venta = 23;

-- ACTUALIZAR UN ESTADO DE VENTA
-- Consultamos la venta 20
SELECT id_venta, estado
FROM venta
WHERE id_venta = 20;
-- La venta pasa de pendiente a en proceso.
UPDATE venta
SET estado = 'en proceso'
WHERE id_venta = 20
  AND estado = 'pendiente';
-- Verificamos el nuevo estado.
SELECT id_venta, estado
FROM venta
WHERE id_venta = 20;

--ACTUALIZAR PRECIO DE SERVICIO
-- Consultamos el precio anterior.
SELECT id_servicio, nombre, precio
FROM servicio
WHERE nombre = 'Filtro de aire';
-- Actualizamos el precio del servicio.
UPDATE servicio
SET precio = 60.00
WHERE nombre = 'Filtro de aire';
-- Verificamos el nuevo precio.
SELECT id_servicio, nombre, precio
FROM servicio
WHERE nombre = 'Filtro de aire';


--CREACION VISTA PARA EMPLEADO
CREATE OR REPLACE VIEW vista_ventas_empleados AS
SELECT
    v.id_venta,
    v.fecha,
    v.estado,
    c.nombre || ' ' || c.apellido AS cliente,
    a.placa,
    e.nombre AS empleado,
    v.adelanto,
    f.total AS total_factura,
    f.forma_pago
FROM venta AS v
JOIN auto AS a
    ON a.placa = v.placa
JOIN cliente AS c
    ON c.id_cliente = a.id_dueno
JOIN empleado AS e
    ON e.id_empleado = v.id_empleado
LEFT JOIN factura AS f
    ON f.id_venta = v.id_venta;


-- CONSULTAMOS LA VISTA

SELECT *
FROM vista_ventas_empleados
ORDER BY id_venta;