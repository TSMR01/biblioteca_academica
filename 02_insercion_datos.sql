-- Active: 1786149165373@@127.0.0.1@3306@biblioteca_academica
-- =====================================================
-- PROYECTO: SISTEMA DE GESTIÓN DE BIBLIOTECA ACADÉMICA
-- ARCHIVO: 02_insercion_datos.sql
-- SENTENCIAS DML - INSERT
-- =====================================================

USE biblioteca_academica;

-- =====================================================
-- INSERTAR CATEGORIAS
-- =====================================================

INSERT INTO categorias
(nombre_categoria, descripcion)
VALUES
('Programación', 'Libros relacionados con desarrollo de software'),
('Bases de Datos', 'Libros sobre bases de datos y SQL'),
('Matemáticas', 'Libros relacionados con cálculo, álgebra y otras áreas matemáticas'),
('Redes', 'Libros sobre redes y comunicaciones'),
('Ingeniería de Software', 'Libros sobre desarrollo y gestión de software');

-- =====================================================
-- INSERTAR USUARIOS
-- =====================================================

INSERT INTO usuarios
(nombre, apellido, correo, telefono, direccion, fecha_registro, estado)
VALUES
('Carlos', 'Hernández', 'carlos.hernandez@gmail.com', '7221111111', 'Toluca', '2026-07-01', 'ACTIVO'),
('Ana', 'Martínez', 'ana.martinez@gmail.com', '7222222222', 'Metepec', '2026-07-02', 'ACTIVO'),
('Luis', 'Gómez', 'luis.gomez@gmail.com', '7223333333', 'Toluca', '2026-07-03', 'ACTIVO'),
('María', 'López', 'maria.lopez@gmail.com', '7224444444', 'Lerma', '2026-07-04', 'ACTIVO'),
('Pedro', 'Ramírez', 'pedro.ramirez@gmail.com', '7225555555', 'Zinacantepec', '2026-07-05', 'ACTIVO');

SELECT * FROM categorias;

SELECT * FROM usuarios;

-- =====================================================
-- INSERTAR AUTORES
-- =====================================================

INSERT INTO autores
(nombre, apellido, nacionalidad)
VALUES
('Robert', 'Martin', 'Estadounidense'),
('Abraham', 'Silberschatz', 'Estadounidense'),
('Thomas', 'Cormen', 'Estadounidense'),
('Andrew', 'Tanenbaum', 'Neerlandés'),
('Ian', 'Sommerville', 'Británico');

-- =====================================================
-- INSERTAR LIBROS
-- =====================================================

INSERT INTO libros
(titulo, isbn, anio_publicacion, editorial,
 cantidad_total, cantidad_disponible, id_categoria, estado)
VALUES
('Código Limpio', '9780132350884', 2008, 'Prentice Hall', 5, 3, 1, 'DISPONIBLE'),
('Fundamentos de Bases de Datos', '9780073523323', 2010, 'McGraw-Hill', 4, 2, 2, 'DISPONIBLE'),
('Introducción a los Algoritmos', '9780262033848', 2009, 'MIT Press', 3, 1, 1, 'DISPONIBLE'),
('Redes de Computadoras', '9780132126953', 2011, 'Pearson', 4, 4, 4, 'DISPONIBLE'),
('Ingeniería de Software', '9780133943030', 2015, 'Pearson', 5, 5, 5, 'DISPONIBLE');

SELECT * FROM autores;

SELECT * FROM libros;

-- =====================================================
-- RELACIONAR LIBROS CON AUTORES
-- =====================================================

INSERT INTO libro_autor
(id_libro, id_autor)
VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 5);

SELECT * FROM libro_autor;

-- =====================================================
-- INSERTAR PRESTAMOS
-- =====================================================

INSERT INTO prestamos
(id_usuario, fecha_prestamo, fecha_limite, estado)
VALUES
(1, '2026-07-10', '2026-07-17', 'ACTIVO'),
(2, '2026-07-12', '2026-07-19', 'CERRADO'),
(1, '2026-07-20', '2026-07-27', 'ACTIVO'),
(3, '2026-07-22', '2026-07-29', 'ACTIVO'),
(4, '2026-08-01', '2026-08-08', 'ACTIVO');

SELECT * FROM prestamos;

-- =====================================================
-- INSERTAR DETALLE DE PRESTAMOS
-- =====================================================

INSERT INTO detalle_prestamo
(id_prestamo, id_libro, cantidad)
VALUES
(1, 1, 1),
(1, 2, 1),
(2, 4, 1),
(3, 3, 1),
(4, 2, 1),
(5, 5, 1);

SELECT * FROM detalle_prestamo;

-- =====================================================
-- INSERTAR DEVOLUCIONES
-- =====================================================

INSERT INTO devoluciones
(id_detalle, fecha_devolucion, estado_libro, observaciones)
VALUES
(3, '2026-07-20', 'BUENO', 'Devuelto sin daños');

SELECT * FROM devoluciones;

-- =====================================================
-- INSERTAR MULTAS
-- =====================================================

INSERT INTO multas
(id_devolucion, monto, motivo, fecha_multa, estado_pago)
VALUES
(1, 20.00, 'Entrega fuera de la fecha límite', '2026-07-20', 'PENDIENTE');

SELECT * FROM multas;