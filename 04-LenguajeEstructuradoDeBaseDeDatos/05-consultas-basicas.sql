/*=========================================================================
SQL - LDD en SQLServer

Archivo: 05-consultas-basicas.sql

Descripción: Introducción en la ejecuación de las primeras consultas de recepción de datos

===========================================================================*/

USE comercial_db;
GO

--UTILIZANDO EL OPERADOR ASTERISCO ( * ), NO ES MUY RECOMENDABLE
--*, TODAS LA COLUMNAS

SELECT * 
FROM productos;

-- SELECCIONAR COLUMNAS NESESARIOS (PROYECCIÓN)

SELECT 
nombre
FROM estudios;

SELECT
	codigo;
	nombre;
	precio
FROM productos;
GO 

SELECT 
	nombre,apellido_paterno telefono,
	correo
FROM clientes;
GO

SELECT 
	nombre,
	apellido_paterno


--Alias columnas
-- es un nombre temporal asignado a una columna delntro del resultado una consulta

SELECT
codigo;
nombre;
precio;
FROM productos;


SELECT 
	codgo AS codigo_producto;
	nombre AS nombre_producto;
	precio AS precio_unitaria;
FROM productos;

SELECT
	codigo AS 'codigo producto',
	nombre AS 'nombre producto',
	precio AS 'precio unitaria'
FROM productos;
GO

--OTRA FORMA DEL ALIAS
SELECT 
	codgo  codigo_producto;
	nombre nombre_producto;
	precio precio_unitaria;
FROM productos;
GO

--ALIAS DE TABLA

SELECT
	p.codigo,
	p.nombre,
	p.precio
FROM productos AS p;
GO

SELECT
	productos.codigo,
	productos.nombre,
	productos.precio
FROM productos;
GO

SELECT
	productos.codigo,
	productos.nombre,
	productos.precio
FROM productos AS p;
GO

SELECT 
	id_categori,
	nombre AS [nombre_categoria],
	id_producto,
	nombre AS [nombre_producto],
	precio,
	existencia
FROM categorias AS c
INNER JOIN
productos AS p
ON c.id_categoria = p.id_categoria;
GO

-- COLIMNA CALULADA
-- SELECCIONAR LOS DATOS DE LOS PRODUCTOS Y EL VALOR DEL INVENTARIO

/*
	()
	* , /
	%
	+ , -
*/

SELECT
	p.codigo AS #,
	p.nombre AS [nombre_producto],
	p.precio AS [precio_producto],
	p.existencia AS [existencia_producto],
	precio * existencia AS valor_inventario
FROM productos AS p;

-- TODO: ver ejemplos con campos calculados y operadores aritmetico



SELECT 
	dv.id_venta AS [#venta],
	dv.contidad