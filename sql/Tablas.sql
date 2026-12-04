CREATE TABLE cliente (
    id_cliente SERIAL PRIMARY KEY,
    nombre     VARCHAR(50) NOT NULL,
    apellido   VARCHAR(50) NOT NULL,
    telefono   VARCHAR(15) NOT NULL
);

CREATE TABLE empleado (
    id_empleado SERIAL PRIMARY KEY,
    nombre      VARCHAR(50) NOT NULL,
    telefono    VARCHAR(15) NOT NULL,
    cargo       VARCHAR(20) NOT NULL CHECK (cargo IN ('mecanico', 'dueno'))
);

CREATE TABLE modelo (
    id_modelo SERIAL PRIMARY KEY,
    nombre    VARCHAR(50) NOT NULL,
    marca     VARCHAR(50) NOT NULL
);

CREATE TABLE categoria (
    id_categoria SERIAL PRIMARY KEY,
    nombre       VARCHAR(50) NOT NULL
);

--con llaves foraneas

CREATE TABLE auto (
    placa     VARCHAR(10) PRIMARY KEY,
    id_dueno  INT NOT NULL,
    color     VARCHAR(30) NOT NULL,
    id_modelo INT NOT NULL,
    anio      INT NOT NULL,
    CONSTRAINT fk_auto_cliente FOREIGN KEY (id_dueno)  REFERENCES cliente(id_cliente),
    CONSTRAINT fk_auto_modelo  FOREIGN KEY (id_modelo) REFERENCES modelo(id_modelo)
);

CREATE TABLE servicio (
    id_servicio  SERIAL PRIMARY KEY,
    nombre       VARCHAR(100) NOT NULL,
    precio       NUMERIC(10,2) NOT NULL,
    stock        INT CHECK (stock >= 0),
    id_categoria INT NOT NULL,
    CONSTRAINT fk_servicio_categoria FOREIGN KEY (id_categoria) REFERENCES categoria(id_categoria)
);

CREATE TABLE venta (
    id_venta    SERIAL PRIMARY KEY,
    fecha       DATE NOT NULL,
    estado      VARCHAR(20) NOT NULL DEFAULT 'pendiente'
                CHECK (estado IN ('pendiente', 'en proceso', 'terminada', 'entregada')),
    adelanto    NUMERIC(10,2) NOT NULL DEFAULT 0,
    id_empleado INT NOT NULL,
    placa       VARCHAR(10) NOT NULL,
    CONSTRAINT fk_venta_empleado FOREIGN KEY (id_empleado) REFERENCES empleado(id_empleado),
    CONSTRAINT fk_venta_auto     FOREIGN KEY (placa)       REFERENCES auto(placa)
);

CREATE TABLE detalle_servicio (
    id_detalle_serv SERIAL PRIMARY KEY,
    precio          NUMERIC(10,2) NOT NULL,
    id_venta        INT NOT NULL,
    id_servicio     INT NOT NULL,
    cantidad        INT NOT NULL CHECK (cantidad > 0),
    fue_pedido      BOOLEAN NOT NULL DEFAULT FALSE,
    CONSTRAINT fk_detalle_venta    FOREIGN KEY (id_venta)    REFERENCES venta(id_venta),
    CONSTRAINT fk_detalle_servicio FOREIGN KEY (id_servicio) REFERENCES servicio(id_servicio)
);

CREATE TABLE factura (
    id_factura SERIAL PRIMARY KEY,
    fecha      DATE NOT NULL,
    forma_pago VARCHAR(20) NOT NULL
               CHECK (forma_pago IN ('efectivo', 'tarjeta', 'transferencia')),
    total      NUMERIC(10,2) NOT NULL,
    -- UNIQUE hace que la relación con venta sea 1 a 1
    id_venta   INT NOT NULL UNIQUE,
    CONSTRAINT fk_factura_venta FOREIGN KEY (id_venta) REFERENCES venta(id_venta)
);
--nueva tabla despues de segunda reunion
CREATE TABLE lavado (
    id_lavado SERIAL PRIMARY KEY,
    monto     NUMERIC(10,2) NOT NULL CHECK (monto > 0),
    id_venta  INT NOT NULL,
    CONSTRAINT fk_lavado_venta FOREIGN KEY (id_venta) REFERENCES venta(id_venta)
);
-- ARREGLOS
ALTER TABLE factura DROP CONSTRAINT factura_forma_pago_check; 
ALTER TABLE factura ADD CHECK (forma_pago IN ('efectivo', 'tarjeta', 'transferencia', 'QR')); -- aumento de qr