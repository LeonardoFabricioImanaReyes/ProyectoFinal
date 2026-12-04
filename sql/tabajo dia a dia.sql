--nuevo insert, verificacion que no haya datos antiguos con ese telefono (0 filas)
SELECT c.id_cliente, c.nombre, a.placa, v.id_venta, v.estado
FROM cliente c
LEFT JOIN auto a  ON a.id_dueno = c.id_cliente
LEFT JOIN venta v ON v.placa    = a.placa
WHERE c.telefono = '70099999'
--insert
INSERT INTO cliente (nombre, apellido, telefono)
VALUES ('Prueba', 'Dml', '70099999');

INSERT INTO auto (placa, id_dueno, color, id_modelo, anio)
VALUES ('DML-001',
        (SELECT id_cliente FROM cliente WHERE telefono = '70099999'),
        'gris',
        (SELECT MIN(id_modelo) FROM modelo),
        2015);
INSERT INTO venta (fecha, id_empleado, placa)
VALUES (CURRENT_DATE,
        (SELECT MIN(id_empleado) FROM empleado),
        'DML-001')
--datos subidos con exito
SELECT c.id_cliente, c.nombre, a.placa, v.id_venta, v.estado, v.adelanto
FROM cliente c
LEFT JOIN auto a  ON a.id_dueno = c.id_cliente
LEFT JOIN venta v ON v.placa    = a.placa
WHERE c.telefono = '70099999';

-- update
UPDATE venta
SET estado   = 'en proceso',
    adelanto = 100
WHERE placa = 'DML-001'
  AND estado = 'pendiente';
--Antes del delete
SELECT 'venta' AS tabla, COUNT(*) AS filas FROM venta WHERE placa = 'DML-001'
UNION ALL
SELECT 'auto', COUNT(*) FROM auto WHERE placa = 'DML-001'
UNION ALL
SELECT 'cliente', COUNT(*) FROM cliente WHERE telefono = '70099999';
--  datos actualizados: 'en proceso', 100.00
SELECT id_venta, estado, adelanto FROM venta WHERE placa = 'DML-001';

-- delete (desde venta hasta cliente, para no tener error por dependencias)
DELETE FROM venta   WHERE placa = 'DML-001';
DELETE FROM auto    WHERE placa = 'DML-001';
DELETE FROM cliente WHERE telefono = '70099999';
--comprobacion del delete
SELECT 'venta' AS tabla, COUNT(*) AS filas FROM venta WHERE placa = 'DML-001'
UNION ALL
SELECT 'auto', COUNT(*) FROM auto WHERE placa = 'DML-001'
UNION ALL
SELECT 'cliente', COUNT(*) FROM cliente WHERE telefono = '70099999'