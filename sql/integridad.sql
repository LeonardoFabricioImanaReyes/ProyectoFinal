--VIOLACION DE CHECK. Estado no permitido
INSERT INTO venta (fecha, id_empleado, placa, estado)
SELECT CURRENT_DATE, id_empleado, placa, 'cancelada'
FROM venta
LIMIT 1;

-- VIOLACION DE CHECK. Solo se permiten los cargos mecanico y dueno.
INSERT INTO empleado (nombre, telefono, cargo)
VALUES ('Empleado Prueba', '70000000', 'cajero');

-- VIOLACION DE UNIQUE. Una venta no puede tener dos facturas.
INSERT INTO factura (fecha, forma_pago, total, id_venta)
SELECT fecha, forma_pago, total, id_venta
FROM factura
LIMIT 1;

