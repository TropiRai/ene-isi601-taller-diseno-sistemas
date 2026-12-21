-- =====================================================
-- Minimarket "La Esquina" - Modelo lógico (Tarea 1B)
-- ISI601 Taller de Diseño de Sistemas - ENE
-- Autor: Raimundo Lisboa Pradenas
-- Motor: MySQL 8.x
-- =====================================================

DROP DATABASE IF EXISTS la_esquina;
CREATE DATABASE la_esquina CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE la_esquina;

-- ---------- Ubicación ----------
CREATE TABLE PROVINCIA (
    id_provincia      INT          NOT NULL AUTO_INCREMENT,
    nombre_provincia  VARCHAR(50)  NOT NULL,
    PRIMARY KEY (id_provincia)
) ENGINE=InnoDB;

CREATE TABLE COMUNA (
    id_comuna      INT          NOT NULL AUTO_INCREMENT,
    nombre_comuna  VARCHAR(50)  NOT NULL,
    id_provincia   INT          NOT NULL,
    PRIMARY KEY (id_comuna),
    CONSTRAINT fk_comuna_provincia
        FOREIGN KEY (id_provincia) REFERENCES PROVINCIA (id_provincia)
) ENGINE=InnoDB;

-- ---------- Proveedores ----------
CREATE TABLE PROVEEDOR (
    run_proveedor     VARCHAR(12)  NOT NULL,
    nombre            VARCHAR(100) NOT NULL,
    telefono          VARCHAR(15)  NOT NULL,
    calle             VARCHAR(100) NOT NULL,
    numero_direccion  VARCHAR(10)  NOT NULL,
    id_comuna         INT          NOT NULL,
    PRIMARY KEY (run_proveedor),
    CONSTRAINT fk_proveedor_comuna
        FOREIGN KEY (id_comuna) REFERENCES COMUNA (id_comuna)
) ENGINE=InnoDB;

-- ---------- Productos ----------
CREATE TABLE MARCA (
    id_marca      INT          NOT NULL AUTO_INCREMENT,
    nombre_marca  VARCHAR(50)  NOT NULL,
    PRIMARY KEY (id_marca)
) ENGINE=InnoDB;

CREATE TABLE CLASIFICACION_PRODUCTO (
    id_clasificacion      INT          NOT NULL AUTO_INCREMENT,
    nombre_clasificacion  VARCHAR(50)  NOT NULL,
    PRIMARY KEY (id_clasificacion)
) ENGINE=InnoDB;

CREATE TABLE PRODUCTO (
    codigo_barra       VARCHAR(20)    NOT NULL,
    descripcion        VARCHAR(150)   NOT NULL,
    precio_unitario    DECIMAL(10,2)  NOT NULL,          -- sin IVA
    fecha_vencimiento  DATE           NULL,              -- opcional
    capacidad_envase   VARCHAR(20)    NULL,              -- opcional
    id_marca           INT            NOT NULL,
    id_clasificacion   INT            NOT NULL,
    PRIMARY KEY (codigo_barra),
    CONSTRAINT fk_producto_marca
        FOREIGN KEY (id_marca) REFERENCES MARCA (id_marca),
    CONSTRAINT fk_producto_clasificacion
        FOREIGN KEY (id_clasificacion) REFERENCES CLASIFICACION_PRODUCTO (id_clasificacion)
) ENGINE=InnoDB;

CREATE TABLE COTIZACION (
    run_proveedor    VARCHAR(12)    NOT NULL,
    codigo_barra     VARCHAR(20)    NOT NULL,
    fecha_validez    DATE           NOT NULL,
    precio_ofertado  DECIMAL(10,2)  NOT NULL,
    PRIMARY KEY (run_proveedor, codigo_barra, fecha_validez),
    CONSTRAINT fk_cotizacion_proveedor
        FOREIGN KEY (run_proveedor) REFERENCES PROVEEDOR (run_proveedor),
    CONSTRAINT fk_cotizacion_producto
        FOREIGN KEY (codigo_barra) REFERENCES PRODUCTO (codigo_barra)
) ENGINE=InnoDB;

-- ---------- Promociones ----------
CREATE TABLE PROMOCION (
    id_promocion          INT           NOT NULL AUTO_INCREMENT,
    nombre_promocion      VARCHAR(50)   NOT NULL,
    porcentaje_descuento  DECIMAL(5,2)  NOT NULL,
    fecha_inicio          DATE          NOT NULL,
    fecha_termino         DATE          NOT NULL,
    id_clasificacion      INT           NOT NULL,
    PRIMARY KEY (id_promocion),
    CONSTRAINT fk_promocion_clasificacion
        FOREIGN KEY (id_clasificacion) REFERENCES CLASIFICACION_PRODUCTO (id_clasificacion)
) ENGINE=InnoDB;

-- ---------- Clientes y cupones ----------
CREATE TABLE CLIENTE (
    id_cliente  INT           NOT NULL AUTO_INCREMENT,      -- correlativo único
    run_cliente VARCHAR(12)   NOT NULL,
    nombre      VARCHAR(50)   NOT NULL,
    apellido    VARCHAR(50)   NOT NULL,
    telefono    VARCHAR(15)   NOT NULL,
    correo      VARCHAR(100)  NULL,                         -- opcional
    PRIMARY KEY (id_cliente),
    CONSTRAINT uq_cliente_run UNIQUE (run_cliente)
) ENGINE=InnoDB;

CREATE TABLE CUPON (
    numero_cupon          INT           NOT NULL AUTO_INCREMENT,
    porcentaje_descuento  DECIMAL(5,2)  NOT NULL,
    fecha_validez         DATE          NOT NULL,           -- válido solo por un día
    id_cliente            INT           NOT NULL,
    PRIMARY KEY (numero_cupon),
    CONSTRAINT fk_cupon_cliente
        FOREIGN KEY (id_cliente) REFERENCES CLIENTE (id_cliente)
) ENGINE=InnoDB;

-- ---------- Personal y turnos ----------
CREATE TABLE CAJERO (
    run_cajero  VARCHAR(12)    NOT NULL,
    nombre      VARCHAR(50)    NOT NULL,
    apellido    VARCHAR(50)    NOT NULL,
    telefono    VARCHAR(15)    NOT NULL,
    valor_hora  DECIMAL(10,2)  NOT NULL,   -- el salario mensual se calcula, no se almacena
    PRIMARY KEY (run_cajero)
) ENGINE=InnoDB;

CREATE TABLE TURNO (
    id_turno      INT          NOT NULL AUTO_INCREMENT,
    nombre_turno  VARCHAR(50)  NOT NULL,
    hora_inicio   TIME         NOT NULL,
    hora_salida   TIME         NOT NULL,
    PRIMARY KEY (id_turno)
) ENGINE=InnoDB;

-- Regla de negocio: en un turno trabajan dos cajeros (se valida a nivel de aplicación)
CREATE TABLE CAJERO_TURNO (
    run_cajero  VARCHAR(12)  NOT NULL,
    id_turno    INT          NOT NULL,
    fecha       DATE         NOT NULL,   -- permite identificar domingos (+20%)
    PRIMARY KEY (run_cajero, id_turno, fecha),
    CONSTRAINT fk_ct_cajero
        FOREIGN KEY (run_cajero) REFERENCES CAJERO (run_cajero),
    CONSTRAINT fk_ct_turno
        FOREIGN KEY (id_turno) REFERENCES TURNO (id_turno)
) ENGINE=InnoDB;

-- ---------- Ventas ----------
CREATE TABLE COMPROBANTE_VENTA (
    numero_comprobante  INT            NOT NULL AUTO_INCREMENT,
    fecha_venta         DATE           NOT NULL,
    total_venta         DECIMAL(10,2)  NOT NULL,
    descuento           DECIMAL(10,2)  NULL,      -- opcional
    numero_cupon        INT            NULL,      -- no todos compran con cupón
    run_cajero          VARCHAR(12)    NOT NULL,
    PRIMARY KEY (numero_comprobante),
    CONSTRAINT fk_cv_cupon
        FOREIGN KEY (numero_cupon) REFERENCES CUPON (numero_cupon),
    CONSTRAINT fk_cv_cajero
        FOREIGN KEY (run_cajero) REFERENCES CAJERO (run_cajero)
) ENGINE=InnoDB;

CREATE TABLE DETALLE_VENTA (
    numero_comprobante          INT            NOT NULL,
    codigo_barra                VARCHAR(20)    NOT NULL,
    cantidad                    INT            NOT NULL,
    monto_total                 DECIMAL(10,2)  NOT NULL,
    monto_descuento_promocion   DECIMAL(10,2)  NOT NULL DEFAULT 0,
    id_promocion                INT            NULL,
    PRIMARY KEY (numero_comprobante, codigo_barra),
    CONSTRAINT fk_dv_comprobante
        FOREIGN KEY (numero_comprobante) REFERENCES COMPROBANTE_VENTA (numero_comprobante),
    CONSTRAINT fk_dv_producto
        FOREIGN KEY (codigo_barra) REFERENCES PRODUCTO (codigo_barra),
    CONSTRAINT fk_dv_promocion
        FOREIGN KEY (id_promocion) REFERENCES PROMOCION (id_promocion)
) ENGINE=InnoDB;
