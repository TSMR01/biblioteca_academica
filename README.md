# Sistema de Gestión de Biblioteca Académica

## Descripción

Este proyecto consiste en el diseño e implementación de una base de datos relacional para la gestión de una biblioteca académica. La base de datos permite almacenar y relacionar información de usuarios, libros, autores, categorías, préstamos, devoluciones y multas.

El proyecto fue desarrollado utilizando MySQL y contiene sentencias DDL, DML y consultas SQL para recuperar información mediante filtros, agrupaciones, subconsultas y relaciones entre múltiples tablas.

## Objetivo

Diseñar e implementar una base de datos relacional que permita administrar la información de una biblioteca académica y realizar consultas para la recuperación de datos.

## Base de datos

La base de datos utilizada se denomina:

`biblioteca_academica`

Está compuesta por las siguientes tablas:

- usuarios
- categorias
- autores
- libros
- libro_autor
- prestamos
- detalle_prestamo
- devoluciones
- multas

## Estructura del proyecto

- `01_creacion_base_datos.sql`: creación de la base de datos, tablas, llaves y restricciones.
- `02_insercion_datos.sql`: inserción de los datos de prueba.
- `03_actualizacion_eliminacion.sql`: operaciones UPDATE y DELETE.
- `04_consultas.sql`: consultas básicas, JOIN, agrupaciones, HAVING y subconsultas.
- `ENTIDAD - RELACIÓN.jpg`: diagrama entidad-relación de la base de datos.
- `evidencias/`: capturas de la ejecución y validación de la base de datos.

## Funcionalidades

La base de datos permite:

- Registrar usuarios.
- Registrar libros, autores y categorías.
- Relacionar libros con sus autores.
- Registrar préstamos.
- Registrar devoluciones.
- Registrar multas.
- Consultar libros disponibles.
- Consultar préstamos realizados por los usuarios.
- Obtener el historial de préstamos.
- Generar consultas utilizando múltiples tablas.

## Consultas realizadas

Se desarrollaron consultas para:

1. Listar todos los libros.
2. Mostrar libros por categoría.
3. Mostrar libros prestados por usuario.
4. Mostrar préstamos vencidos.
5. Mostrar autores con más libros registrados.
6. Mostrar el número de préstamos por categoría.
7. Mostrar usuarios con más préstamos.
8. Mostrar libros disponibles.
9. Mostrar el historial de préstamos.
10. Consultar información utilizando múltiples tablas.
11. Utilizar GROUP BY y HAVING.
12. Utilizar subconsultas.

## Validación

Se realizaron pruebas para comprobar:

- Integridad referencial mediante llaves foráneas.
- Restricciones CHECK.
- Restricciones UNIQUE.
- Consistencia de los datos.
- Correcta ejecución de las consultas.

## Tecnologías utilizadas

- MySQL Server 8.0
- SQL
- Visual Studio Code
- Git
- GitHub

## Conclusión

El proyecto permitió aplicar los fundamentos de las bases de datos relacionales mediante el diseño y construcción de una base de datos para una biblioteca académica. Se utilizaron sentencias DDL y DML, consultas SQL, relaciones entre múltiples tablas, funciones de agrupación, subconsultas y restricciones de integridad para garantizar la organización y consistencia de la información.