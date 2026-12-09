CREATE DATABASE IF NOT EXISTS novacomercial_demo
  DEFAULT CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE novacomercial_demo;

CREATE TABLE IF NOT EXISTS usuarios (
    usuarioID INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    usuario VARCHAR(50) NOT NULL UNIQUE,
    contrasenia VARCHAR(255) NOT NULL,
    rol VARCHAR(50) NOT NULL,
    estado TINYINT(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS categoria (
    categoriaID INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL UNIQUE,
    descripcion VARCHAR(150) NULL,
    estado TINYINT(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS productos (
    productoID INT PRIMARY KEY AUTO_INCREMENT,
    codigo VARCHAR(50) NOT NULL UNIQUE,
    nombre VARCHAR(150) NOT NULL,
    descripcion VARCHAR(150) NULL,
    precioCompra DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    precioVenta DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    categoriaID INT NOT NULL,
    estado TINYINT(1) NOT NULL DEFAULT 1,
    stock INT NOT NULL DEFAULT 0,
    fechaVencimiento DATE NULL,
    INDEX idx_productos_categoriaID (categoriaID),
    CONSTRAINT fk_productos_categoria
        FOREIGN KEY (categoriaID) REFERENCES categoria(categoriaID)
        ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS clientes (
    clienteID INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(150) NOT NULL,
    tipoDocumento VARCHAR(50) NULL,
    numeroDocumento VARCHAR(50) NULL,
    telefono VARCHAR(20) NULL,
    direccion VARCHAR(150) NULL,
    estado TINYINT(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS ventas (
    ventaID INT PRIMARY KEY AUTO_INCREMENT,
    fecha DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    clienteID INT NOT NULL,
    usuarioID INT NOT NULL,
    total DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    tipoComprobante VARCHAR(50) NULL,
    estado TINYINT(1) NOT NULL DEFAULT 1,
    pago DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    vuelto DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    tipoPago VARCHAR(50) NOT NULL DEFAULT 'efectivo',
    estadoPago VARCHAR(50) NOT NULL DEFAULT 'pagado',
    fechaPago DATETIME NULL,
    token VARCHAR(100) NULL UNIQUE,
    INDEX idx_ventas_fecha (fecha),
    INDEX idx_ventas_estadoPago (estadoPago),
    INDEX idx_ventas_tipoPago (tipoPago),
    INDEX idx_ventas_clienteID (clienteID),
    INDEX idx_ventas_usuarioID (usuarioID),
    CONSTRAINT fk_ventas_cliente
        FOREIGN KEY (clienteID) REFERENCES clientes(clienteID)
        ON DELETE RESTRICT,
    CONSTRAINT fk_ventas_usuario
        FOREIGN KEY (usuarioID) REFERENCES usuarios(usuarioID)
        ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS detalleventa (
    detalleID INT PRIMARY KEY AUTO_INCREMENT,
    ventaID INT NOT NULL,
    productoID INT NOT NULL,
    cantidad INT NOT NULL,
    precioUnitario DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    subtotal DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    estadoPago VARCHAR(20) NOT NULL DEFAULT 'pagado',
    montoPagado DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    saldoPendiente DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    fechaPago DATETIME NULL,
    INDEX idx_detalleventa_ventaID (ventaID),
    INDEX idx_detalleventa_productoID (productoID),
    CONSTRAINT fk_detalleventa_venta
        FOREIGN KEY (ventaID) REFERENCES ventas(ventaID)
        ON DELETE CASCADE,
    CONSTRAINT fk_detalleventa_producto
        FOREIGN KEY (productoID) REFERENCES productos(productoID)
        ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS venta_pagos (
    pagoID INT PRIMARY KEY AUTO_INCREMENT,
    ventaID INT NOT NULL,
    tipoPago VARCHAR(30) NOT NULL,
    monto DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    fechaPago DATETIME NOT NULL,
    estado TINYINT NOT NULL DEFAULT 1,
    creado_en DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_venta_pagos_venta (ventaID),
    INDEX idx_venta_pagos_fecha (fechaPago),
    INDEX idx_venta_pagos_tipo (tipoPago),
    CONSTRAINT fk_venta_pagos_venta
        FOREIGN KEY (ventaID) REFERENCES ventas(ventaID)
        ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS compras (
    compraID INT PRIMARY KEY AUTO_INCREMENT,
    fecha DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    proveedor VARCHAR(150) NULL,
    comprobante VARCHAR(80) NULL,
    total DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    observacion VARCHAR(255) NULL,
    usuarioID INT NULL,
    estado TINYINT NOT NULL DEFAULT 1,
    creado_en TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_compras_fecha (fecha),
    INDEX idx_compras_usuarioID (usuarioID)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS detallecompra (
    detalleCompraID INT PRIMARY KEY AUTO_INCREMENT,
    compraID INT NOT NULL,
    productoID INT NOT NULL,
    cantidad INT NOT NULL,
    precioCompra DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    precioVenta DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    subtotal DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    fechaVencimiento DATE NULL,
    INDEX idx_detallecompra_compraID (compraID),
    INDEX idx_detallecompra_productoID (productoID),
    CONSTRAINT fk_detallecompra_compra
        FOREIGN KEY (compraID) REFERENCES compras(compraID)
        ON DELETE CASCADE,
    CONSTRAINT fk_detallecompra_producto
        FOREIGN KEY (productoID) REFERENCES productos(productoID)
        ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS kardex_movimientos (
    kardexID INT PRIMARY KEY AUTO_INCREMENT,
    productoID INT NOT NULL,
    fecha DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    tipoMovimiento VARCHAR(20) NOT NULL,
    concepto VARCHAR(50) NOT NULL,
    referenciaTipo VARCHAR(30) NULL,
    referenciaID INT NULL,
    cantidadEntrada INT NOT NULL DEFAULT 0,
    cantidadSalida INT NOT NULL DEFAULT 0,
    saldoAnterior INT NOT NULL DEFAULT 0,
    saldoNuevo INT NOT NULL DEFAULT 0,
    costoUnitario DECIMAL(10,2) NULL,
    precioUnitario DECIMAL(10,2) NULL,
    totalMovimiento DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    observacion VARCHAR(255) NULL,
    usuarioID INT NULL,
    creado_en TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_kardex_producto_fecha (productoID, fecha),
    INDEX idx_kardex_referencia (referenciaTipo, referenciaID),
    INDEX idx_kardex_concepto (concepto),
    CONSTRAINT fk_kardex_producto
        FOREIGN KEY (productoID) REFERENCES productos(productoID)
        ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS cierres (
    cierreID INT PRIMARY KEY AUTO_INCREMENT,
    fecha DATE NOT NULL,
    tipopago VARCHAR(50) NOT NULL,
    total_ventas DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    total_pagado DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    total_pendiente DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    total_pendientes_cobrados DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    total_recibido DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    total_vuelto DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    total_compra DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    total_ganancia DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    fisico DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    diferencia DECIMAL(10,2) GENERATED ALWAYS AS (fisico - total_recibido) STORED,
    observacion VARCHAR(255) NULL,
    usuarioID INT NULL,
    usuario_cierre INT NULL,
    creado_en TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    estado INT NOT NULL DEFAULT 1,
    INDEX idx_cierres_fecha (fecha),
    INDEX idx_cierres_usuarioID (usuarioID),
    INDEX idx_cierres_usuario_cierre (usuario_cierre),
    CONSTRAINT fk_cierres_usuario
        FOREIGN KEY (usuarioID) REFERENCES usuarios(usuarioID)
        ON DELETE SET NULL,
    CONSTRAINT fk_cierres_usuario_cierre
        FOREIGN KEY (usuario_cierre) REFERENCES usuarios(usuarioID)
        ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT IGNORE INTO usuarios (usuarioID, nombre, usuario, contrasenia, rol, estado)
VALUES (1, 'Administrador', 'admin', 'NovaDemo2026!', 'administrador', 1);

INSERT IGNORE INTO categoria (categoriaID, nombre, descripcion, estado)
VALUES (1, 'prodeditable', 'Productos con precio editable en POS', 1);

INSERT IGNORE INTO clientes (clienteID, nombre, tipoDocumento, numeroDocumento, telefono, direccion, estado)
VALUES (1, 'Cliente general', 'DNI', '00000000', '', '', 1);


-- Datos de demostracion completamente ficticios para NovaComercial.
INSERT IGNORE INTO categoria (categoriaID, nombre, descripcion, estado) VALUES
(2, 'Bebidas', 'Bebidas envasadas de ejemplo', 1),
(3, 'Abarrotes', 'Productos de despensa ficticios', 1),
(4, 'Limpieza', 'Articulos de limpieza ficticios', 1);

INSERT IGNORE INTO productos (productoID, codigo, nombre, descripcion, precioCompra, precioVenta, categoriaID, estado, stock, fechaVencimiento) VALUES
(1, 'DEMO-EDIT', 'Producto editable', 'Producto de ejemplo con precio editable', 1.00, 2.00, 1, 1, 25, NULL),
(2, 'NV-BEB-001', 'Agua mineral 600 ml', 'Botella de agua ficticia', 1.20, 2.00, 2, 1, 38, '2027-12-31'),
(3, 'NV-ABA-001', 'Arroz extra 1 kg', 'Bolsa de arroz ficticia', 3.20, 4.50, 3, 1, 24, '2027-08-31'),
(4, 'NV-LIM-001', 'Jabon multiuso 500 ml', 'Limpiador ficticio', 4.00, 6.50, 4, 1, 16, '2028-06-30'),
(5, 'NV-BEB-002', 'Jugo de durazno 1 L', 'Jugo ficticio', 4.50, 6.00, 2, 1, 20, '2027-05-31');

INSERT IGNORE INTO clientes (clienteID, nombre, tipoDocumento, numeroDocumento, telefono, direccion, estado) VALUES
(2, 'Valeria Rios (DEMO)', 'DNI', '70000001', '900000001', 'Direccion ficticia 101', 1),
(3, 'Mateo Salas (DEMO)', 'DNI', '70000002', '900000002', 'Direccion ficticia 202', 1),
(4, 'Cliente Mostrador (DEMO)', 'RUC', '20000000001', '900000003', 'Direccion ficticia 303', 1);

INSERT IGNORE INTO ventas (ventaID, fecha, clienteID, usuarioID, total, tipoComprobante, estado, pago, vuelto, tipoPago, estadoPago, fechaPago, token) VALUES
(1, '2026-11-26 10:15:00', 2, 1, 8.50, 'Boleta', 1, 10.00, 1.50, 'efectivo', 'pagado', '2026-11-26 10:15:00', 'demo-nova-venta-0001'),
(2, '2026-11-27 16:40:00', 3, 1, 22.00, 'Boleta', 1, 22.00, 0.00, 'yape', 'pagado', '2026-11-27 16:40:00', 'demo-nova-venta-0002');

INSERT IGNORE INTO detalleventa (detalleID, ventaID, productoID, cantidad, precioUnitario, subtotal, estadoPago, montoPagado, saldoPendiente, fechaPago) VALUES
(1, 1, 2, 1, 2.00, 2.00, 'pagado', 2.00, 0.00, '2026-11-26 10:15:00'),
(2, 1, 3, 1, 4.50, 4.50, 'pagado', 4.50, 0.00, '2026-11-26 10:15:00'),
(3, 1, 5, 1, 2.00, 2.00, 'pagado', 2.00, 0.00, '2026-11-26 10:15:00'),
(4, 2, 4, 2, 6.50, 13.00, 'pagado', 13.00, 0.00, '2026-11-27 16:40:00'),
(5, 2, 5, 1, 6.00, 6.00, 'pagado', 6.00, 0.00, '2026-11-27 16:40:00'),
(6, 2, 2, 1, 3.00, 3.00, 'pagado', 3.00, 0.00, '2026-11-27 16:40:00');

INSERT IGNORE INTO venta_pagos (pagoID, ventaID, tipoPago, monto, fechaPago, estado) VALUES
(1, 1, 'efectivo', 8.50, '2026-11-26 10:15:00', 1),
(2, 2, 'yape', 22.00, '2026-11-27 16:40:00', 1);

INSERT IGNORE INTO compras (compraID, fecha, proveedor, comprobante, total, observacion, usuarioID, estado) VALUES
(1, '2026-11-25 09:00:00', 'Distribuidora Ficticia del Pacifico', 'DEMO-C001', 160.00, 'Compra inicial de demostracion', 1, 1);
INSERT IGNORE INTO detallecompra (detalleCompraID, compraID, productoID, cantidad, precioCompra, precioVenta, subtotal, fechaVencimiento) VALUES
(1, 1, 2, 40, 1.20, 2.00, 48.00, '2027-12-31'),
(2, 1, 3, 20, 3.20, 4.50, 64.00, '2027-08-31'),
(3, 1, 4, 12, 4.00, 6.50, 48.00, '2028-06-30');

INSERT IGNORE INTO kardex_movimientos (kardexID, productoID, fecha, tipoMovimiento, concepto, referenciaTipo, referenciaID, cantidadEntrada, cantidadSalida, saldoAnterior, saldoNuevo, costoUnitario, precioUnitario, totalMovimiento, observacion, usuarioID) VALUES
(1, 2, '2026-11-25 09:00:00', 'entrada', 'compra', 'compra', 1, 40, 0, 0, 40, 1.20, 2.00, 48.00, 'Movimiento ficticio de demostracion', 1),
(2, 3, '2026-11-25 09:00:00', 'entrada', 'compra', 'compra', 1, 20, 0, 0, 20, 3.20, 4.50, 64.00, 'Movimiento ficticio de demostracion', 1),
(3, 4, '2026-11-25 09:00:00', 'entrada', 'compra', 'compra', 1, 12, 0, 0, 12, 4.00, 6.50, 48.00, 'Movimiento ficticio de demostracion', 1);
