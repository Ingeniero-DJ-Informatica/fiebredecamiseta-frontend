-- ============================================================
-- SCHEMA SQL - FIEBRE DE CAMISETA
-- Base de Datos: H2 / Oracle
-- Descripción: Script para crear la estructura completa de la base de datos
-- ============================================================

-- ============================================================
-- ELIMINAR TABLAS Y SECUENCIAS EXISTENTES (si existen)
-- ============================================================

DROP TABLE IF EXISTS orden_items CASCADE;
DROP TABLE IF EXISTS ordenes CASCADE;
DROP TABLE IF EXISTS carrito_items CASCADE;
DROP TABLE IF EXISTS productos CASCADE;
DROP TABLE IF EXISTS categorias CASCADE;
DROP TABLE IF EXISTS usuarios CASCADE;

DROP SEQUENCE IF EXISTS seq_usuarios;
DROP SEQUENCE IF EXISTS seq_categorias;
DROP SEQUENCE IF EXISTS seq_productos;
DROP SEQUENCE IF EXISTS seq_carrito_items;
DROP SEQUENCE IF EXISTS seq_ordenes;
DROP SEQUENCE IF EXISTS seq_orden_items;

-- ============================================================
-- CREAR SECUENCIAS PARA GENERACIÓN AUTOMÁTICA DE IDs
-- ============================================================

CREATE SEQUENCE seq_usuarios START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE seq_categorias START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE seq_productos START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE seq_carrito_items START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE seq_ordenes START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE seq_orden_items START WITH 1 INCREMENT BY 1;

-- ============================================================
-- CREAR TABLAS
-- ============================================================

-- Tabla: usuarios
-- Descripción: Almacena información de los usuarios del sistema
-- Roles: ROLE_CLIENTE, ROLE_VENDEDOR, ROLE_SUPER_ADMIN
CREATE TABLE usuarios (
    id BIGINT NOT NULL PRIMARY KEY,
    nombre VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    rol VARCHAR(255) NOT NULL,
    estado BOOLEAN NOT NULL,
    created_at TIMESTAMP
);

-- Tabla: categorias
-- Descripción: Categorías de productos (ej: Liga Chilena, Premier League, etc.)
CREATE TABLE categorias (
    id_categoria BIGINT NOT NULL PRIMARY KEY,
    nombre VARCHAR(255)
);

-- Tabla: productos
-- Descripción: Productos de la tienda (camisetas)
-- Estados: ACTIVO, INACTIVO
CREATE TABLE productos (
    id BIGINT NOT NULL PRIMARY KEY,
    nombre VARCHAR(255) NOT NULL,
    descripcion VARCHAR(255),
    precio INT NOT NULL,
    stock INT NOT NULL,
    id_categoria BIGINT NOT NULL,
    imagen_url VARCHAR(255),
    estado VARCHAR(255) NOT NULL,
    created_at TIMESTAMP,
    FOREIGN KEY (id_categoria) REFERENCES categorias(id_categoria)
);

-- Tabla: carrito_items
-- Descripción: Items en el carrito de compras de cada usuario
CREATE TABLE carrito_items (
    id BIGINT NOT NULL PRIMARY KEY,
    id_usuario BIGINT NOT NULL,
    id_producto BIGINT NOT NULL,
    cantidad INT NOT NULL,
    created_at TIMESTAMP,
    updated_at TIMESTAMP,
    FOREIGN KEY (id_usuario) REFERENCES usuarios(id),
    FOREIGN KEY (id_producto) REFERENCES productos(id)
);

-- Tabla: ordenes
-- Descripción: Órdenes de compra realizadas por los usuarios
-- Estados: PENDIENTE, CONFIRMADA, ENVIADA, ENTREGADA, CANCELADA
CREATE TABLE ordenes (
    id BIGINT NOT NULL PRIMARY KEY,
    id_usuario BIGINT NOT NULL,
    total INT NOT NULL,
    estado VARCHAR(255) NOT NULL,
    direccion_envio VARCHAR(255),
    telefono_contacto VARCHAR(255),
    notas VARCHAR(255),
    created_at TIMESTAMP,
    updated_at TIMESTAMP,
    FOREIGN KEY (id_usuario) REFERENCES usuarios(id)
);

-- Tabla: orden_items
-- Descripción: Items individuales de cada orden de compra
CREATE TABLE orden_items (
    id BIGINT NOT NULL PRIMARY KEY,
    id_orden BIGINT NOT NULL,
    id_producto BIGINT NOT NULL,
    cantidad INT NOT NULL,
    precio_unitario INT NOT NULL,
    subtotal INT NOT NULL,
    created_at TIMESTAMP,
    FOREIGN KEY (id_orden) REFERENCES ordenes(id),
    FOREIGN KEY (id_producto) REFERENCES productos(id)
);

-- ============================================================
-- COMENTARIOS ADICIONALES
-- ============================================================

-- NOTA PARA ORACLE:
-- Si necesitas ejecutar este script en Oracle, realiza los siguientes cambios:
-- 1. Reemplazar DROP TABLE IF EXISTS por:
--    BEGIN
--      EXECUTE IMMEDIATE 'DROP TABLE orden_items CASCADE CONSTRAINTS';
--    EXCEPTION WHEN OTHERS THEN NULL;
--    END;
--    /
--
-- 2. Reemplazar nextval('seq_usuarios') por seq_usuarios.NEXTVAL
-- 3. Reemplazar NOW() por SYSDATE
-- 4. Reemplazar BOOLEAN por NUMBER(1) (0 = false, 1 = true)

-- ============================================================
-- FIN DEL SCRIPT
-- ============================================================
