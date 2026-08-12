# Construcción de Base de Datos con lenguaje SQL

El lenguaje SQL ( Structure Query Lenguage ), se divide en cinco gandes categorias:

1. DDL (Data Definition Lenguage)
2. DML (Data Manipulation Lenguage)
3. DQL (Data Query lenguage)
4. DCL (Data Control Lenguage - Controla Permisos) - GRANT, REVOKE
5. TCL (Transaction Control Lenguage - Controla Transacciones) - BEING, TRANSACTION, CIMMIT, ROLLBACK, SAVEPOINT

## SQL - DDL

**Lenguaje de Definición de Datos**

Se utiliza para **crear y modificar la estructura** de una base de datos

Con DDL trabajamos sobre los objetos de la base de datos:





**Comandos Principales**

| Comando | Función |
|---|---|
| CREATE | Crea objeetos de la base de datos |
| LATER | Modifica objetos de la base de datos |
| DROP | Elimina objetos de la base de datos |
| TRUNCATE | Vacia una tabla |
| RENAME | Renombrar objetos ( Segun el SGBD) |


## SQL - DML

**Lenguaje de Manipulación de DAtos**

Sirve para **trabaja con la información almacenada**

Con este lenguaje no se cambia la estructura, si no los registros

**Comandos Principales**

| Comando | Función |
|---|---|
| INSERT | Inserta Registro |
| UPDATE | Actualiza Registros |
| DELATE | Elimina Registros |


## SQL - DQL

**Lenguaje de Consultya de Datos**

Su funcion es **consultar información**

Este es probablemente el grupo más utilizado

**Comando Principal**


| Comando | Función |
|---|---|
| SELECT | Consulta información |

Generakmente se conbina con : 

- WHERE
- ORDER BY
- GROUP GY
- HAVING
- JOIN (LEFT, INNER, FULL, CROSS)
- DISTICNT
- TOP/LIMIT
- Funciones de Agregación (SUM, AVG, MIN, MAX, COUNT)
- Window Fuctions (Funciones de Ventana)


## Nomenclatura para la construcción de la Base de Datos (Snake case)

La nomenclatura para la construcción que se recomienda hoy si se bisca una nomenckatura moderna, portable y alineada con buenas practicas en distintos motores de base de datos.

La razon en que funcione de forma consistente en **SQL SERVER, MYSQL o MARIADB** y especialmente **POSTGRESQL** , donde los identificadores sin comillas se convierten automaticamente a minusculas, Con **sake_case** evitas problemas de mayusculas y haces que las consultas sean más legibles.

| Objeto | Convención | Ejemplo |
|---|---|---|
| Base de Datos | snake_case | control_escolar |
| Esquema | snake_case | ventas, rh, seguridad |
| Tabla | Singular a snake_case | cliente, pedido, detalle_pedido |
| Columna | snake_case | cliente_id, fecha_registro, correo-electronico |
| PK | <tabla>_id | cliente_id, producto_id |
| FK | igual que la PK referenciada | cliente_id, categoria_id |
| Tabla de Puente | <tabla1>_<Tabla2> | alumno_curso |


## Nombrar las Restricciones

- pk_cliente
- fk_pedido_cliente
- uq_cliente_correo_electronico
- ck_producto_precio
- df_cliente_activo
- ix_pedido_fecha

**Prefijos**

- pk (Primary key)
- fk (Foreing key)
- uq (Unique)
- ck (check)
- df (default)
- ix (index)

## ALTER

Permite modificar una tabla existente

Puede:

- Agregar Columnas
- Eliminar Columnas