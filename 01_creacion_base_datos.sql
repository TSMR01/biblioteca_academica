-- Active: 1786149165373@@127.0.0.1@3306@biblioteca_academica
-- =====================================================
-- PROYECTO: SISTEMA DE GESTIÓN DE BIBLIOTECA ACADÉMICA
-- ARCHIVO: 01_creacion_base_datos.sql
-- SENTENCIAS DDL
-- =====================================================

CREATE DATABASE IF NOT EXISTS biblioteca_academica;

USE biblioteca_academica;

-- =====================================================
-- TABLA: USUARIOS
-- =====================================================

CREATE TABLE usuarios (
    id_usuario INT AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100) NOT NULL,
    correo VARCHAR(150) NOT NULL UNIQUE,
    telefono VARCHAR(20),
    direccion VARCHAR(200),
    fecha_registro DATE NOT NULL,
    estado VARCHAR(20) NOT NULL,

    PRIMARY KEY (id_usuario),

    CHECK (estado IN ('ACTIVO', 'INACTIVO'))
);

SHOW TABLES;

DESCRIBE usuarios;

-- =====================================================
-- TABLA: CATEGORIAS
-- =====================================================

CREATE TABLE categorias (
    id_categoria INT AUTO_INCREMENT,
    nombre_categoria VARCHAR(100) NOT NULL UNIQUE,
    descripcion VARCHAR(255),

    PRIMARY KEY (id_categoria)
);


-- =====================================================
-- TABLA: AUTORES
-- =====================================================

CREATE TABLE autores (
    id_autor INT AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100) NOT NULL,
    nacionalidad VARCHAR(60),

    PRIMARY KEY (id_autor)
);

-- =====================================================
-- TABLA: LIBROS
-- =====================================================

CREATE TABLE libros (
    id_libro INT AUTO_INCREMENT,
    titulo VARCHAR(200) NOT NULL,
    isbn VARCHAR(20) NOT NULL UNIQUE,
    anio_publicacion INT,
    editorial VARCHAR(150),
    cantidad_total INT NOT NULL,
    cantidad_disponible INT NOT NULL,
    id_categoria INT NOT NULL,
    estado VARCHAR(20) NOT NULL,

    PRIMARY KEY (id_libro),

    FOREIGN KEY (id_categoria)
        REFERENCES categorias(id_categoria),

    CHECK (cantidad_total > 0),
    CHECK (cantidad_disponible >= 0),
    CHECK (cantidad_disponible <= cantidad_total),
    CHECK (estado IN ('DISPONIBLE', 'INACTIVO'))
);

-- =====================================================
-- TABLA: LIBRO_AUTOR
-- =====================================================

CREATE TABLE libro_autor (
    id_libro INT NOT NULL,
    id_autor INT NOT NULL,

    PRIMARY KEY (id_libro, id_autor),

    FOREIGN KEY (id_libro)
        REFERENCES libros(id_libro),

    FOREIGN KEY (id_autor)
        REFERENCES autores(id_autor)
);

-- =====================================================
-- TABLA: PRESTAMOS
-- =====================================================

CREATE TABLE prestamos (
    id_prestamo INT AUTO_INCREMENT,
    id_usuario INT NOT NULL,
    fecha_prestamo DATE NOT NULL,
    fecha_limite DATE NOT NULL,
    estado VARCHAR(20) NOT NULL,

    PRIMARY KEY (id_prestamo),

    FOREIGN KEY (id_usuario)
        REFERENCES usuarios(id_usuario),

    CHECK (estado IN ('ACTIVO', 'CERRADO')),
    CHECK (fecha_limite >= fecha_prestamo)
);

-- =====================================================
-- TABLA: DETALLE_PRESTAMO
-- =====================================================

CREATE TABLE detalle_prestamo (
    id_detalle INT AUTO_INCREMENT,
    id_prestamo INT NOT NULL,
    id_libro INT NOT NULL,
    cantidad INT NOT NULL,

    PRIMARY KEY (id_detalle),

    FOREIGN KEY (id_prestamo)
        REFERENCES prestamos(id_prestamo),

    FOREIGN KEY (id_libro)
        REFERENCES libros(id_libro),

    CHECK (cantidad > 0)
);

-- =====================================================
-- TABLA: DEVOLUCIONES
-- =====================================================

CREATE TABLE devoluciones (
    id_devolucion INT AUTO_INCREMENT,
    id_detalle INT NOT NULL UNIQUE,
    fecha_devolucion DATE NOT NULL,
    estado_libro VARCHAR(50) NOT NULL,
    observaciones VARCHAR(255),

    PRIMARY KEY (id_devolucion),

    FOREIGN KEY (id_detalle)
        REFERENCES detalle_prestamo(id_detalle)
);

-- =====================================================
-- TABLA: MULTAS
-- =====================================================

CREATE TABLE multas (
    id_multa INT AUTO_INCREMENT,
    id_devolucion INT NOT NULL UNIQUE,
    monto DECIMAL(10,2) NOT NULL,
    motivo VARCHAR(255) NOT NULL,
    fecha_multa DATE NOT NULL,
    estado_pago VARCHAR(20) NOT NULL,

    PRIMARY KEY (id_multa),

    FOREIGN KEY (id_devolucion)
        REFERENCES devoluciones(id_devolucion),

    CHECK (monto >= 0),
    CHECK (estado_pago IN ('PENDIENTE', 'PAGADO'))
);