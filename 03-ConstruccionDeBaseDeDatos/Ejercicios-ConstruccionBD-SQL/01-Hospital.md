-- =========================================================
-- Base de datos: paciente_expediente
-- Relación 1:1 entre PACIENTE y EXPEDIENTE
-- =========================================================
 
CREATE DATABASE Hospital;
USE Hospital;
 
CREATE TABLE PACIENTE (
    NumPaciente INT PRIMARY KEY,
    Nombre      VARCHAR(50) NOT NULL,
    Ape1        VARCHAR(50) NOT NULL,
    Ape2        VARCHAR(50),
    FechaNaci   DATE NOT NULL
);
 
CREATE TABLE EXPEDIENTE (
 numero_expediente INT NOT NULL IDENTITY(1,1)
    CONSTRAINT pk_expediente
    PRIMARY KEY (numero_expediente),
    fecha_apertura CHAR(3) NOT NULL,
    tipo_sangre CHAR(3) NOT  NULL,
    numero_paciente INT NOT NULL -- FOREIGN KEY
    CONSTRAINT fk_expediente_paciente
    FOREIGN KEY (numero_paciente)
    REFERENCES paciente(numero_paciente),
    CONSTRAINT uq_numero_paciente
    UNIQUE (numero_paciente)
);

![Diagrama](../IMAGENES/Hospital.png)