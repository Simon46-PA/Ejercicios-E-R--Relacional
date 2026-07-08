-- Construcción de base de Datos con SQL-LDD (Create, Alter, Drop)

-- Crear unua base de datos
CREATE DATABASE universidad;
GO 

-- Usar la base de datos
USE universidad;
GO

-- Crear una tabla

CREATE TABLE alumno(
	alumno_id INT, 
	nombre VARCHAR (100),
	apellido_paterno VARCHAR (25),
	apellido_materno VARCHAR (20),
	fecha_nacimineto DATE,
	correo VARCHAR (50)
);
GO

INSERT INTO alumno
VALUES (1, 'Arcadia', 'Vaca', 'Del Corral', '1986-04-07', 'correo@correo.com');

INSERT INTO alumno
VALUES (1, 'Kevin', 'Cabeza', 'De Borrego', '1986-04-07', 'correo@correo.com');

SELECT *
FROM alumno;

-- Restricciones
/*
	Las restricciones son reglas que garantizan la integridad de los datos

	Las más utilizadas son:

	- Primary Key
	- Foreing Key
	- Not Null
	- UNIQUE
	- CHECK
	- DEFAULT
*/

DROP TABLE alumno
	
GO

CREATE TABLE alumno(
a
);

-- MOT NULL
CREATE TABLE profesor(
	profesor_id INT NOT NULL,
	numero_nomina VARCHAR (20) NOT NULL,
	nombre VARCHAR (15) NOT NULL,
	apellido_materno VARCHAR (20) NOT NULL,
	apellidao_paterno VARCHAR (20) NOT NULL,
	fecha_ingreso DATE,
	CONSTRAINT pk_profesor
	PRIMARY KEY (profesor_id)
);




CREATE TABLE categoria(
	categoria_id INT NOT NULL PRIMARY KEY IDENTITY (1,1),
	nombre VARCHAR (20) NOT NULL UNIQUE,
	activo BIT NOT NULL
);
GO

INSERT INTO categoria
VALUES (UPPER('carnes frias'),1);

INSERT INTO categoria
VALUES (UPPER('carnes frias'),1);

DROP TABLE categoria (
	categoria_id INT NOT NULL PRIMARY KEY IDENTITY (1,1)
	nombre VARCHAR (20) NOT NULL
	activo BIT NOT NULL
	CONSTRAINT pk_categoria
	PRIMARY KEY (categoria_id),
	CONSTRAINT uq_categoria_nombre
	UNIQUE(nombre)
);
GO


-- TODO: CREAR LAS TABLAS DE LAS OTRAS DOS FORMAS
-- TODO: CHECK