INSERT INTO cliente (nombre, apellido, telefono) VALUES
('Juan',   'Pérez',     '70012345'),
('María',  'Rojas',     '71234567'),
('Carlos', 'Suárez',    '72345678'),
('Lucía',  'Vargas',    '73456789'),
('Pedro',  'Gutiérrez', '74567890');

INSERT INTO empleado (nombre, telefono, cargo) VALUES
('Carlos',  '71122334', 'mecanico'),
('Roberto', '72233445', 'dueno'),
('Diego',   '73344556', 'mecanico'),
('Marcelo', '74455667', 'mecanico'),
('Andrés',  '75566778', 'mecanico');

INSERT INTO modelo (nombre, marca) VALUES
('Corolla', 'Toyota'),
('Hilux', 'Toyota'),
('Sentra', 'Nissan'),
('Santa Fe', 'Hyundia'),
('X3 2026', 'BMW');

INSERT INTO categoria (nombre) VALUES
('Mano de obra'), -- se comprende lavado entre otras cosas
('Frenos'),
('Filtros'),
('Lubricantes'),
('Baterías');

INSERT INTO auto (placa, id_dueno, color, id_modelo, anio) VALUES
('6045-ZPB', 1, 'rojo',   1, 2023),
('5678-DEF', 1, 'negro',  2, 2022),
('4533-GHI', 2, 'blanco', 3, 2019),
('5170-XLG', 3, 'gris',   1, 2021),
('7290-MNO', 5, 'azul',   3, 2026);

INSERT INTO servicio (nombre, precio, stock, id_categoria) VALUES
('Cambio de aceite',              150.00, NULL, 1), --cambio de aceite no tiene stock (mano de obra)
('Cambio de pastillas de freno',  100.00, NULL, 1), -- un cambio no puede tener stock (mano de obra)
('Pastillas de freno delanteras', 220.00, 0,    2),
('Filtro de aceite',               45.00, 8,    3),
('Aceite 5W30 por litro',          60.00, 20,   4);

INSERT INTO venta (fecha, estado, adelanto, id_empleado, placa) VALUES
('2026-11-26', 'entregada',  100.00, 1, '6045-ZPB'),
('2026-11-27', 'entregada',    0.00, 3, '4533-GHI'),
('2026-11-28', 'entregada',   50.00, 1, '5170-XLG'),
('2026-11-30', 'en proceso', 100.00, 3, '5678-DEF'),
('2026-12-01', 'pendiente',    0.00, 4, '6045-ZPB');

INSERT INTO detalle_servicio (precio, id_venta, id_servicio, cantidad, fue_pedido) VALUES
-- venta 1 (Juan): total 515
(150.00,1,1,1, FALSE),
(100.00,1,2,1, FALSE),
(220.00,1,3,1,TRUE),
( 45.00,1,4,1, FALSE),
-- venta 2 (María): total 405 (140 + 4 x 55 + 45)
(140.00,2,1,1,FALSE),
( 55.00,2,5,4, FALSE),
( 45.00,2,4,1,FALSE),
-- venta 3 (Carlos): total 320
(100.00,3,2,1, FALSE),
(220.00,3,3,1, TRUE),
-- venta 4 (Juan, Hilux): total 195
(150.00,4,1,1, FALSE),
( 45.00,4,4,1,FALSE);

INSERT INTO factura (fecha, forma_pago, total, id_venta) VALUES
('2026-11-28', 'efectivo',515.00, 1),
('2026-11-27', 'tarjeta',405.00, 2),
('2026-11-29', 'QR', 320.00, 3);

-- aumento de lavada
INSERT INTO venta (fecha, estado, adelanto, id_empleado, placa) VALUES
('2026-12-02', 'entregada',  0.00, 4, '4533-GHI'),
('2026-12-02', 'entregada',  0.00, 5, '5170-XLG'), -- ojo con este 
('2026-12-02', 'entregada', 50.00, 1, '5678-DEF');

INSERT INTO detalle_servicio (precio, id_venta, id_servicio, cantidad, fue_pedido) VALUES -- de la venta 8
(150.00, 8, 1, 1, FALSE),
( 60.00, 8, 5, 4, FALSE),
( 45.00, 8, 4, 1, FALSE);

INSERT INTO lavado (monto, id_venta) VALUES
(40.00, 6),   -- solo lavada simple
(70.00, 7),   -- solo lavada completa (esta venta no tendrá factura)
(35.00, 4),   -- venta que ya tenía servicios (cambio de aceite + filtro): lavada extra
(45.00, 5),   -- venta pendiente que no tenía nada: por ahora solo la lavada
(50.00, 8);   -- combinada: servicios + lavada

INSERT INTO factura (fecha, forma_pago, total, id_venta) VALUES
('2026-12-02', 'efectivo', 40.00,  6),
('2026-12-02', 'tarjeta',  485.00, 8);


--- ARREGLOS DE TYPEO
UPDATE modelo
SET marca = 'Hyundai'
WHERE nombre = 'Santa Fe';

UPDATE modelo --Para respetar solo modelo y anio de la tabla auto
SET nombre = 'X3' 
WHERE id_modelo = 5;



-- Terminas los inserts para cumplir con el minimo
INSERT INTO cliente (nombre, apellido, telefono) VALUES
('Ana',      'Mamani',      '75678901'),  -- 6  (tiene 2 autos)
('Luis',     'Flores',      '76789012'),  -- 7
('Sofía',    'Cruz',        '77890123'),  -- 8
('Miguel',   'Quispe',      '78901234'),  -- 9
('Valeria',  'Soliz',       '79012345'),  -- 10
('Jorge',    'Salvatierra', '60123456'),  -- 11
('Daniela',  'Ortiz',       '61234567'),  -- 12
('Raúl',     'Medina',      '62345678'),  -- 13
('Camila',   'Justiniano',  '63456789'),  -- 14
('Fernando', 'Chávez',      '64567890'); --15

INSERT INTO modelo (nombre, marca) VALUES
('Yaris',    'Toyota'),   -- 6
('Rav4',     'Toyota'),   -- 7
('Tucson',   'Hyundai'),  -- 8
('Frontier', 'Nissan'),   -- 9
('Rio',      'Kia');      -- 10

INSERT INTO auto (placa, id_dueno, color, id_modelo, anio) VALUES
('3821-KLM', 6,  'blanco', 6,  2020),
('4412-RST', 6,  'plata',  7,  2018),
('2905-BCD', 7,  'negro',  8,  2022),
('6188-FGH', 8,  'rojo',   9,  2017),
('1347-JKL', 9,  'azul',   2,  2021),
('5521-NPQ', 10, 'gris',   4,  2024),
('7743-VWX', 11, 'blanco', 10, 2019),
('3069-YZA', 12, 'verde',  1,  2016),
('8254-CDE', 13, 'negro',  3,  2020),
('2688-HJK', 14, 'plata',  5,  2025);

INSERT INTO servicio (nombre, precio, stock, id_categoria) VALUES
('Cambio de batería',            80.00, NULL, 1),  -- 6
('Batería 12V 60Ah',            650.00, 3,    5),  -- 7
('Filtro de aire',               55.00, 6,    3),  -- 8
('Filtro de combustible',        70.00, 0,    3),  -- 9  (sin stock)
('Discos de freno delanteros',  380.00, 2,    2),  -- 10
('Líquido de frenos',            35.00, 12,   4),  -- 11
('Aceite 15W40 por litro',       50.00, 15,   4),  -- 12
('Alineación y balanceo',       120.00, NULL, 1),  -- 13
('Revisión general',             90.00, NULL, 1),  -- 14
('Batería 12V 45Ah',            480.00, 0,    5);  -- 15 (sin stock)

INSERT INTO venta (fecha, estado, adelanto, id_empleado, placa) VALUES
('2026-11-02', 'entregada',  0.00,   1, '3821-KLM'),  -- 9
('2026-11-04', 'entregada',  100.00, 3, '4412-RST'),  -- 10 (repuesto a pedido)
('2026-11-06', 'entregada',  0.00,   4, '2905-BCD'),  -- 11
('2026-11-09', 'entregada',  70.00,  5, '6188-FGH'),  -- 12 (repuesto a pedido)
('2026-11-11', 'entregada',  150.00, 1, '1347-JKL'),  -- 13
('2026-11-13', 'entregada',  0.00,   3, '5521-NPQ'),  -- 14
('2026-11-16', 'entregada',  300.00, 4, '7743-VWX'),  -- 15 (repuesto a pedido)
('2026-11-18', 'entregada',  0.00,   5, '3069-YZA'),  -- 16
('2026-11-20', 'entregada',  0.00,   1, '8254-CDE'),  -- 17
('2026-11-23', 'entregada',  100.00, 3, '2688-HJK'),  -- 18
('2026-12-03', 'en proceso', 250.00, 4, '5521-NPQ'),  -- 19 (sin factura todavia)
('2026-12-03', 'pendiente',  0.00,   5, '3821-KLM');  -- 20 (sin factura todavia)

INSERT INTO detalle_servicio (precio, id_venta, id_servicio, cantidad, fue_pedido) VALUES
-- venta 9: total 395 (150 + 45 + 4 x 50)
(150.00, 9, 1,  1, FALSE),
( 45.00, 9, 4,  1, FALSE),
( 50.00, 9, 12, 4, FALSE),
-- venta 10: total 320
(100.00, 10, 2,  1, FALSE),
(220.00, 10, 3,  1, TRUE),
-- venta 11: total 730
( 80.00, 11, 6,  1, FALSE),
(650.00, 11, 7,  1, FALSE),
-- venta 12: total 215
( 70.00, 12, 9,  1, TRUE),
( 55.00, 12, 8,  1, FALSE),
( 90.00, 12, 14, 1, FALSE),
-- venta 13: total 535
(380.00, 13, 10, 1, FALSE),
( 35.00, 13, 11, 1, FALSE),
(120.00, 13, 13, 1, FALSE),
-- venta 14: total 495 (150 + 5 x 60 + 45) + lavado 55 = 550
(150.00, 14, 1,  1, FALSE),
( 60.00, 14, 5,  5, FALSE),
( 45.00, 14, 4,  1, FALSE),
-- venta 15: total 560
(480.00, 15, 15, 1, TRUE),
( 80.00, 15, 6,  1, FALSE),
-- venta 16: total 280 (90 + 2 x 35 + 120)
( 90.00, 16, 14, 1, FALSE),
( 35.00, 16, 11, 2, FALSE),
(120.00, 16, 13, 1, FALSE),
-- venta 17: total 250 + lavado 35 = 285
(150.00, 17, 1,  1, FALSE),
( 45.00, 17, 4,  1, FALSE),
( 55.00, 17, 8,  1, FALSE),
-- venta 18: total 555 (150 + 6 x 60 + 45) + lavado 70 = 625
(150.00, 18, 1,  1, FALSE),
( 60.00, 18, 5,  6, FALSE),
( 45.00, 18, 4,  1, FALSE),
-- venta 19 (en proceso): total 500
(380.00, 19, 10, 1, FALSE),
(120.00, 19, 13, 1, FALSE),
-- venta 20 (pendiente): total 90
( 90.00, 20, 14, 1, FALSE);

INSERT INTO lavado (monto, id_venta) VALUES
(55.00, 14),  -- lavada junto con el cambio de aceite
(35.00, 17),
(70.00, 18),  -- lavada completa
(40.00, 20);  -- venta pendiente: servicio + lavada

INSERT INTO factura (fecha, forma_pago, total, id_venta) VALUES
('2026-11-02', 'efectivo',      395.00, 9),
('2026-11-04', 'transferencia', 320.00, 10),
('2026-11-06', 'tarjeta',       730.00, 11),
('2026-11-09', 'efectivo',      215.00, 12),
('2026-11-11', 'QR',            535.00, 13),
('2026-11-13', 'tarjeta',       550.00, 14),
('2026-11-16', 'efectivo',      560.00, 15),
('2026-11-18', 'QR',            280.00, 16),
('2026-11-20', 'tarjeta',       285.00, 17),
('2026-11-23', 'transferencia', 625.00, 18);
