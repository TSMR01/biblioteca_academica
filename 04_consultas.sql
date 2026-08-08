-- =====================================================
-- PROYECTO: SISTEMA DE GESTIÓN DE BIBLIOTECA ACADÉMICA
-- ARCHIVO: 04_consultas.sql
-- CONSULTAS SQL
-- =====================================================

USE biblioteca_academica;

-- =====================================================
-- 1. LISTAR TODOS LOS LIBROS
-- =====================================================

SELECT *
FROM libros;

-- =====================================================
-- 2. MOSTRAR LIBROS POR CATEGORIA
-- =====================================================

SELECT
    l.titulo,
    c.nombre_categoria
FROM libros l
INNER JOIN categorias c
    ON l.id_categoria = c.id_categoria
ORDER BY c.nombre_categoria, l.titulo;

-- =====================================================
-- 3. MOSTRAR LIBROS PRESTADOS POR USUARIO
-- =====================================================

SELECT
    u.nombre,
    u.apellido,
    l.titulo,
    p.fecha_prestamo,
    p.fecha_limite,
    p.estado
FROM usuarios u
INNER JOIN prestamos p
    ON u.id_usuario = p.id_usuario
INNER JOIN detalle_prestamo dp
    ON p.id_prestamo = dp.id_prestamo
INNER JOIN libros l
    ON dp.id_libro = l.id_libro
ORDER BY u.apellido, u.nombre;

-- =====================================================
-- 4. MOSTRAR PRESTAMOS VENCIDOS
-- =====================================================

SELECT
    p.id_prestamo,
    u.nombre,
    u.apellido,
    p.fecha_prestamo,
    p.fecha_limite,
    p.estado
FROM prestamos p
INNER JOIN usuarios u
    ON p.id_usuario = u.id_usuario
WHERE p.fecha_limite < CURDATE()
  AND p.estado = 'ACTIVO'
ORDER BY p.fecha_limite;

-- =====================================================
-- 5. MOSTRAR AUTORES CON MAS LIBROS REGISTRADOS
-- =====================================================

SELECT
    a.id_autor,
    a.nombre,
    a.apellido,
    COUNT(la.id_libro) AS total_libros
FROM autores a
INNER JOIN libro_autor la
    ON a.id_autor = la.id_autor
GROUP BY a.id_autor, a.nombre, a.apellido
ORDER BY total_libros DESC;

-- =====================================================
-- 6. MOSTRAR NUMERO DE PRESTAMOS POR CATEGORIA
-- =====================================================

SELECT
    c.nombre_categoria,
    COUNT(dp.id_detalle) AS total_prestamos
FROM categorias c
INNER JOIN libros l
    ON c.id_categoria = l.id_categoria
INNER JOIN detalle_prestamo dp
    ON l.id_libro = dp.id_libro
GROUP BY c.id_categoria, c.nombre_categoria
ORDER BY total_prestamos DESC;

-- =====================================================
-- 7. MOSTRAR USUARIOS CON MAS PRESTAMOS
-- =====================================================

SELECT
    u.id_usuario,
    u.nombre,
    u.apellido,
    COUNT(p.id_prestamo) AS total_prestamos
FROM usuarios u
INNER JOIN prestamos p
    ON u.id_usuario = p.id_usuario
GROUP BY u.id_usuario, u.nombre, u.apellido
ORDER BY total_prestamos DESC;

-- =====================================================
-- 8. MOSTRAR LIBROS DISPONIBLES
-- =====================================================

SELECT
    id_libro,
    titulo,
    cantidad_total,
    cantidad_disponible,
    estado
FROM libros
WHERE cantidad_disponible > 0
  AND estado = 'DISPONIBLE'
ORDER BY titulo;

-- =====================================================
-- 9. MOSTRAR HISTORIAL DE PRESTAMOS
-- =====================================================

SELECT
    p.id_prestamo,
    CONCAT(u.nombre, ' ', u.apellido) AS usuario,
    l.titulo AS libro,
    p.fecha_prestamo,
    p.fecha_limite,
    p.estado
FROM prestamos p
INNER JOIN usuarios u
    ON p.id_usuario = u.id_usuario
INNER JOIN detalle_prestamo dp
    ON p.id_prestamo = dp.id_prestamo
INNER JOIN libros l
    ON dp.id_libro = l.id_libro
ORDER BY p.fecha_prestamo DESC;

-- =====================================================
-- 10. CONSULTA CON MULTIPLES TABLAS RELACIONADAS
-- =====================================================

SELECT
    CONCAT(u.nombre, ' ', u.apellido) AS usuario,
    l.titulo AS libro,
    c.nombre_categoria AS categoria,
    CONCAT(a.nombre, ' ', a.apellido) AS autor,
    p.fecha_prestamo,
    p.fecha_limite,
    p.estado
FROM usuarios u
INNER JOIN prestamos p
    ON u.id_usuario = p.id_usuario
INNER JOIN detalle_prestamo dp
    ON p.id_prestamo = dp.id_prestamo
INNER JOIN libros l
    ON dp.id_libro = l.id_libro
INNER JOIN categorias c
    ON l.id_categoria = c.id_categoria
INNER JOIN libro_autor la
    ON l.id_libro = la.id_libro
INNER JOIN autores a
    ON la.id_autor = a.id_autor
ORDER BY p.fecha_prestamo DESC;

-- =====================================================
-- 11. USO DE GROUP BY Y HAVING
-- =====================================================

SELECT
    u.id_usuario,
    u.nombre,
    u.apellido,
    COUNT(p.id_prestamo) AS total_prestamos
FROM usuarios u
INNER JOIN prestamos p
    ON u.id_usuario = p.id_usuario
GROUP BY u.id_usuario, u.nombre, u.apellido
HAVING COUNT(p.id_prestamo) > 1;

-- =====================================================
-- 12. SUBCONSULTA - LIBROS QUE HAN SIDO PRESTADOS
-- =====================================================

SELECT
    id_libro,
    titulo
FROM libros
WHERE id_libro IN (
    SELECT id_libro
    FROM detalle_prestamo
);

USE biblioteca_academica;

SHOW TABLES;

SELECT * FROM usuarios;
SELECT * FROM libros;
SELECT * FROM prestamos;

