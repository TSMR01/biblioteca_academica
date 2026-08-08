-- =====================================================
-- PROYECTO: SISTEMA DE GESTIÓN DE BIBLIOTECA ACADÉMICA
-- ARCHIVO: 03_actualizacion_eliminacion.sql
-- SENTENCIAS DML - UPDATE Y DELETE
-- =====================================================

USE biblioteca_academica;

-- =====================================================
-- ACTUALIZAR DATOS DE UN USUARIO
-- =====================================================

UPDATE usuarios
SET telefono = '7229999999'
WHERE id_usuario = 1;

SELECT * 
FROM usuarios
WHERE id_usuario = 1;

-- =====================================================
-- ACTUALIZAR ESTADO DE UNA MULTA
-- =====================================================

UPDATE multas
SET estado_pago = 'PAGADO'
WHERE id_multa = 1;

SELECT *
FROM multas;

-- =====================================================
-- INSERTAR REGISTRO TEMPORAL
-- =====================================================

INSERT INTO categorias
(nombre_categoria, descripcion)
VALUES
('Temporal', 'Categoría utilizada para demostrar DELETE');

SELECT *
FROM categorias;

-- =====================================================
-- ELIMINAR REGISTRO TEMPORAL
-- =====================================================

DELETE FROM categorias
WHERE nombre_categoria = 'Temporal';

SELECT *
FROM categorias;

INSERT INTO prestamos
(id_usuario, fecha_prestamo, fecha_limite, estado)
VALUES
(999, '2026-08-07', '2026-08-14', 'ACTIVO');

UPDATE libros
SET cantidad_disponible = -1
WHERE id_libro = 1;

SELECT
    id_libro,
    titulo,
    cantidad_total,
    cantidad_disponible
FROM libros
WHERE id_libro = 1;

INSERT INTO usuarios
(nombre, apellido, correo, telefono, direccion, fecha_registro, estado)
VALUES
('Prueba', 'Duplicado', 'carlos.hernandez@gmail.com',
 '7220000000', 'Toluca', '2026-08-07', 'ACTIVO');0