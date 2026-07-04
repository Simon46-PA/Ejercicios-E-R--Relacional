# Ejercicios del modelo ER

## Ejercicio 1.

![Solución Ejercicio 2](../img/ER/EJERCICIO%201.drawio.png)
## Ejercicio 2.

Una universidad administra profesores y cursos

>De cada profesor se almacena :
- Número de profesor
- Nombre
- Especialidad

>De cada Curso se almacena:

- Número de Curso
- Nombre del curso
- Créditos

>Reglas de negocio

1. Un profesor Puede impartir varios cursos
2. Un curso solamente puede ser impartido por un profesor
3. Puede existir un profesor que actualmente no imparta cursos
4. Todo curso debe estar asignado a un profesor 

>Lo que se debe realizar:

- Identificar y dibujar las Entidades
- Identificar y dibujar la Relación **IMPARTE**
- Identificar la razon de Cardinalidad
- Determinar la participación

### Solución del Ejercicio

![Solución Ejercicio 2](../img/ER/EJERCICIO%202.drawio.png)

## Ejercicio 3

Una escuela administra alumnos y materias

>Cada alumno se almacena :

- Matricula
- Nombre
- Semestre

>De cada Materia se almacena:

- Clave de la Materia
- Nombre de la Materia
- Creditos   

>Reglas del Negocio

1. Un alumno puede inscribirse en varias materias
2. Una Materio puede tener muchos Alumnos inscritos
3. Puede existir una materia sin Alumnos
4. Todo alumno debe esatr incrito en almenos una Materia
5. De cada inscripción se desea almacenar:

    - Fecha de inscripción
    - Calificación final

Nota: La relación se debe de llamar **INSCRIBE**

### Solucion del Ejercicio
![Solución del Ejercicio 2](../img/ER/EJERCICIO%203%20.drawio.png)

### Ejercicio 4

Una empresa se dedica a la venta de productos de limpieza al por mayor, y necesita registrar lo sigiente
>De los clientes necesitan almacenar

- Identificador del cliente
- Nombre del cliente, el cual es una persona normal

>De los productos de Ventas

- Nombre de pedido
- Fecha del pedido

>De los productos

- Numero de Producto
- Nombre del producto
- precio del Producto

>Rega del Negocio

1. Un cliente puede realizar muchos pedido
2. Cada pedido pertenece a un solo cliente
3. Un pedido contiene varios productos
4. Un producto puede aparecer en muchos pedido
5. Un pedido debe de contener al menos un producto
6. Un producto puede no haber sido no vendido
7. El detalle del pedido no existe sin pedido
8. El detalle del pedido no existe sin producto
9. El detalle del pedido almacena cantidad vendida y precio de venta

### Solución del Ejercicio

![Solución del Ejercicio 4]()

