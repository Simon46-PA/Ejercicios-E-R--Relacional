CREATE DATABASE bdejemplo;
GO

USE bdejemplo;
GO

--ALTER TABLE

CREATE TABLE alumno(
	alumno_id INT NOT NULL IDENTITY (1,1),
	nombre VARCHAR (20) NOT NULL,
	apellido_paterno VARCHAR (15) NOT NULL,
	apellido_materno VARCHAR (15)

);

-- Agregar una comlumna
ALTER TABLE alumno
ADD telefono VARCHAR(20);

-- Agregar varias columnas
ALTER TABLE alumno
ADD curp CHAR(18),
RFC CHAR NOT NULL;
GO

-- Modificar un campo
ALTER TABLE alumno
ALTER COLUMN
telefono VARCHAR(30);
GO

--Restricciones
--Primary Key
ALTER TABLE alumno
ADD CONSTRAINT pk_alumno
PRIMARY KEY(alumno_id);

-- Foreing Key
CREATE TABLE carrera(
	carrera_id INT NOT NULL IDENTITY(1,1),
	nombre VARCHAR (30) NOT NULL
);
GO

ALTER TABLE alumno
ADD CONSTRAINT pk_carrera
PRIMARY KEY (carrera_id);
GO

ALTER TABLE alumno
ADD carrera_id INT NOT NULL;
GO

ALTER TABLE alumno
ADD CONSTRAINT fk_alumno_carrera
FOREIGN KEY (carrera_id)
REFERENCES carrear(carrera_id)
ON DELETE CASCADE
ON UPDATE NO ACTION;

-- CHECK
ALTER TABLE alumno
ADD edad INT NOTNULL;

-- Restricciones Check
ALTER TABLE alumno
ADD CONTRAINT ck_alumno_edad
CHECK (edad>0)

ALTER TABLE alumno
ADD CONSTRAINT ck_alumno_telefono
CHECK (telefono LIKE '[0-9][0-9][0-9]-[0-9][0-9][0-9]-[0-9][0-9][0-9][0-9]');

INSERT INTO carrera
VALUES ('Tecnologias de Información');

INSERT INTO alumno
VALUES ('Monito Torivio','Cervantez',
	'Chimpo','4444444', 
	'sdjnakdd','ksbsdbdhbas',
	1,18);

ALTER TABLE alumno
ADD CONTRAINT pk_alumno
PRIMARY KEY(alumno_id);

-- Restriccion default
ALTER TABLE alumno
ADD activo BIT NOT NULL;

ALTER TABLE alumno
ADD CONSTRAINT df_alumno_activo
DEFAULT 1
FOR activo;

-- UNIQUE
ALTER TABLE carrera
ADD CONSTRAINT uq_carrera_nombre
UNIQUE (nombre);

-- Eliminar Restricciones

-- Restriccion FK
ALTER TABLE alumno
DROP CONSTRAINT pf_alumno_carrera;

-- Eliminar PK
ALTER TABLE alumno
DROP CONSTRAINT pk_alumno;

ALTER TABLE carrera
DROP CONSTRAINT pk_carrera;

-- Eliminar Check
ALTER TABLE alumno
DROP CONSTRAINT ck_alumno_edad;

ALTER TABLE alumno
DROP CONSTRAINT ck_alumno_telefono;

-- Eliminar Unique
ALTER TABLE carrera
DROP CONSTRAINT uq_carrera_nombre;

-- Eliminar Columna
ALTER TABLE alumno
DROP COLUMN carrera_id;

-- DROP 8elimina objetos de la base de datos completos(tables,views, stored produres, trigger,bd))

DROP TABLE carrera;
DROP TABLE alumno;

-- Eliminar la Bd

USE master;
GO

IF OBJECT_ID('bdejemplo') IS NOT NULL
BEGIN 
	DROP DATABASE bdejemplo;
END 


