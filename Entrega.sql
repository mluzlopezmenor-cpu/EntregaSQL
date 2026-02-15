/* 1. Crea el esquema de la BBDD.
 
 Se ha creado mediante la opción "Archivo" - "Nuevo" - "Diagrama ER" y se ha observado que
 hay tablas que continen información sobre empleados, clientes, películas, tiendas,
 inventario, alquileres, direcciones, pagos, actores, idiomas y categorías.
 También se ha observado que todas las relaciones entre tablas son de tipo 1:N, excepto una, que es
 de tipo N:N  */

/* 2. Muestra los nombres de todas las películas con una clasificación por
edades de ‘R’.*/

SELECT "title"
FROM "film"
WHERE "rating" = 'R';

-- Devuelve 195 registros de un total de 1.000


-- 3. Encuentra los nombres de los actores que tengan un “actor_id” entre 30 y 40.

SELECT "actor_id", "first_name"
FROM "actor"
WHERE "actor_id" BETWEEN 30 AND 40;

-- Devuelve los nombres de los 11 registros con id entre 30 y 40 (ambos incluidos)


-- 4. Obtén las películas cuyo idioma coincide con el idioma original.

SELECT "title"
FROM "film"
WHERE "language_id" = "original_language_id";

SELECT count (*)
FROM "film"
WHERE "original_language_id" IS NOT NULL ;

/* No se ha obtenido ningún resultado, porque en el campo "original_language_id" no se han introducido
 valores. Para comprobarlo, se ha pedido que cuente el número de películas con el campo
 "orignal_language_id" diferente de NULL y el resultado ha sido 0. */


-- 5. Ordena las películas por duración de forma ascendente.

SELECT "title", "length"
FROM "film"
ORDER BY "length" DESC;

-- Con este script se puede observar que la película más larga dura 185 minutos y la más corta, 46.


-- 6. Encuentra el nombre y apellido de los actores que tengan ‘Allen’ en su apellido.

SELECT "first_name", "last_name"
FROM "actor"
WHERE "last_name" = 'ALLEN';

SELECT "first_name", "last_name"
FROM "actor"
WHERE "last_name" LIKE '%ALLEN%';

/* Con este script, se obtienen 3 actores (de un total de 200): Cuba, Kim y Meryl, pero queda la duda de si hay algún actor
 apellido contenga 'Allen" en el apellido. 
 
 Para resolverla, se ha utilizado la palabra clave "LIKE" sugerida por Copilot (en los apuntes no se
 ha encontrado nada similar.
 
 El resultado ha sido el mismo: 3 actores.  */


/* 7. Encuentra la cantidad total de películas en cada clasificación de la tabla “film” y muestra la clasificación junto 
 * con el recuento.*/

SELECT "rating", COUNT (*)
FROM "film"
GROUP BY "rating";

/* El resultado nos muestra que hay 5 clasificaciones, PG, R, NC-17, PG-13 y G con 194, 195, 210, 223 
 y 178 películas, respectivamente. Que sumados, nos dan las 1.000 películas de la tabla. */


/* 8. Encuentra el título de todas las películas que son ‘PG-13’ o tienen una duración mayor
  a 3 horas en la tabla film.*/

SELECT "title", "rating", "length"
FROM "film"
WHERE "rating" = 'PG-13' OR  "length" > 180;

/* El resultado incluye 253 películas, 223 con clasificación igual a 'PG-13' y 39 con duración superior
 a 180 minutos, pero 9 de ellas tienen clasificación igual a 'PG-13' */


-- 9. Encuentra la variabilidad de lo que costaría reemplazar las películas.

SELECT VARIANCE("replacement_cost") AS "variabilidad_reemplazo"
FROM "film";

-- La variabilidad de lo que costaría reemplazar las películas es 36,61
 

-- 10. Encuentra la mayor y menor duración de una película de nuestra BBDD.

SELECT MAX ("length") AS "duración_máxima", MIN ("length") AS "duración_mínima"
FROM "film";

-- Ejecutando el script, obtenemos que la duración máxima son 185 minutos y la mínima, 46.

-- 11. Encuentra lo que costó el antepenúltimo alquiler ordenado por día.

SELECT "payment_date", "amount", "payment_id"
FROM "payment"
ORDER BY "payment_date" 
OFFSET 16046 LIMIT 1;

/*Al ejecutar el script, observamos que el último día de ventas registradas fue el 14/02/06
 y que el antepenúltimo alquiler corresponde al payment_id número 4.947 (registro 16.047 de 16.049)
 que costó 2,99 */


/* 12. Encuentra el título de las películas en la tabla “film” que no sean ni ‘NC-
17’ ni ‘G’ en cuanto a su clasificación.*/

SELECT "title", "rating"
FROM "film"
WHERE "rating" <> 'NC-17'AND "rating" <> 'G';

/*El resultado es el listado de las 612 películas (de 1.000) cuya clasificación no es ni 'NC-17' ni 
 'G', que en total, suman 388.*/ 


/* 13. Encuentra el promedio de duración de las películas para cada clasificación de la tabla 
 film y muestra la clasificación junto con el promedio de duración.*/

SELECT "rating", AVG("length") AS "promedio_duracion"
FROM "film"
GROUP BY "rating";

/*Al ejecutar este script vemos que las películas clasificadas como "PG" duran un promedio de 112 minutos
 las clasificadas como "R", 118 minutos, las clasificadas como "NC-17", 113 minutos, las clasificadas
 como "PG-13", 120 minutos y las clasificadas como "G", 111 minutos. */


/* 14. Encuentra el título de todas las películas que tengan una duración mayor a 180 minutos.*/

SELECT "title", "length"
FROM "film"
WHERE "length" > 180;

-- El resultado son las 39 películas que durn más de 180 minutos
 
-- 15. ¿Cuánto dinero ha generado en total la empresa?

SELECT SUM(amount) AS "dinero_generado"
FROM "payment";

-- Entendiendo que el dinero generado es la suma de todos los pagos recibidos, el importe es 67.416,51


-- 16. Muestra los 10 clientes con mayor valor de id.

SELECT *
FROM "customer";

SELECT "customer_id", CONCAT("first_name",' ', "last_name")
FROM "customer"
ORDER BY "customer_id" DESC
LIMIT 10;

/*Hay un total de 599 clientes con un customer_id entre 1 y 599, por lo tanto, esta consulta muestra
 los clientes con id entre 590 y 599 */


-- 17. Encuentra el nombre y apellido de los actores que aparecen en la película con título ‘Egg Igby’.

SELECT DISTINCT "actor"."actor_id", CONCAT("actor"."first_name", ' ', "actor"."last_name")
FROM "actor"
JOIN "film_actor"
	ON "actor"."actor_id" = "film_actor"."actor_id"
	WHERE "actor"."actor_id" IN 
	(
			SELECT "film_actor"."actor_id"
			FROM "film_actor"
			JOIN "film" 
				ON "film_actor"."film_id" = "film"."film_id"
				WHERE "film"."title"= 'EGG IGBY'
);

/* Utilizando subconsultas y la cláusula DISTICT, para evitar que los actores se repitan tantas veces como películas tienen en 
 la tabla películas, se obtien el nombre de los 5 actores/actrices que aparencen en la película 'EGG IGBY'*/


-- 18. Selecciona todos los nombres de las películas únicos.

SELECT DISTINCT "title"
FROM "film"; 

-- Nos selecciona las 1.000 películas porque no hay ninguna repetida.


/* 19. Encuentra el título de las películas que son comedias y tienen una duración mayor a 180 minutos
 en la tabla “film”.*/
 

SELECT "film"."title", "film"."length", "category"."name"
FROM "film"
JOIN "film_category"
	ON "film"."film_id" = "film_category"."film_id"
JOIN "category"
	ON "film_category"."category_id" = "category"."category_id"
WHERE "category"."name" = 'Comedy' AND "film"."length" > 180;


/* El resultado de esta consulta son 3 películas "Control Anthem", "Saturn Name" y "Searchers Wait", de un total de 58 películas
 de comedia. */


/* 20. Encuentra las categorías de películas que tienen un promedio de duración superior a 110 minutos y muestra el nombre 
de la categoría junto con el promedio de duración.*/


WITH "promedios_duracion_categoria" AS (
	SELECT "category"."name", AVG("film"."length") AS "promedio_duracion"
	FROM "category"
	JOIN "film_category"
		ON "category"."category_id" = "film_category"."category_id"
	JOIN "film"
		ON "film_category"."film_id" = "film"."film_id"
	GROUP BY "category"."category_id", "category"."name"
)
SELECT "name", "promedio_duracion"
FROM "promedios_duracion_categoria"
WHERE "promedio_duracion" > 110;

-- El resultado muestra que 13 de las 16 categorías tienen una media de duración superior a 110 minutos.


-- 21. ¿Cuál es la media de duración del alquiler de las películas?

SELECT AVG("return_date" - "rental_date")
FROM "rental";

/* En este apartado se ha requerido la ayuda de Copilot en 2 ocasiones: primero para encontrar cómo hacer una resta de fechas (no
 soy consciente de que se haya explicado en el módulo) y para interpretar el resultado, que es 4 days 24:36:28.541706, es decir 5 días,
 36 minutos y 28 segundos. Resumiendo, yo sola no habría podido hacerlo. */


-- 22. Crea una columna con el nombre y apellidos de todos los actores y actrices.

SELECT CONCAT("first_name", ' ', "last_name") AS "nombre_y_apellido"
FROM "actor";

-- Este script muestra una columna llamada "nombre_y_apellido" con 200 filas, no añade ninguna columna a la tabla ya existente.


-- 23. Números de alquiler por día, ordenados por cantidad de alquiler de forma descendente.

SELECT DATE("rental_date"), COUNT ("rental_date") AS "número de películas alquiladas"
FROM "rental"
GROUP BY DATE("rental_date")
ORDER BY "número de películas alquiladas" DESC;

/* La consulta muestra que se han alquilado películas en 41 días, siendo el 31/07/05 el de mayor volumen de alquileres, con 679
películas alquiladas y el 24/05/05 el de menor volumen, con 8 películas.*/ 


-- 24. Encuentra las películas con una duración superior al promedio.

SELECT "title", "length" 
FROM "film"
WHERE "length" > (SELECT AVG("length") FROM "film");

/* El resultado son las 489 películas, de un total de 1.000, que tienen una duración superior al promedio, que es 115,27 minutos. Hasta aquí un script
 relativamente sencillo, a excepción del "SELECT" dentro de la condición a cumplir. El problema viene cuando se quiere incluir también
 el promedio de duración en cada resultado.*/

WITH "duracion_promedio" AS (
    SELECT AVG("length") AS "promedio_duracion"
    FROM "film"
)
SELECT "film"."title","film"."length", "duracion_promedio"."promedio_duracion"
FROM "film","duracion_promedio" 
WHERE "film"."length" > "duracion_promedio"."promedio_duracion";

-- Para poder incluir el promedio, se ha utilizado un CTE.


-- 25. Averigua el número de alquileres registrados por mes.

SELECT EXTRACT(MONTH FROM "rental_date") AS "mes", SUM("rental_id")
FROM "rental"
GROUP BY "mes";

/* El resultado nos muestra que agosto es el mes en que más películas se alquilan, con un total de 74.459.462, y septiembre en el que
menos, con un total de 669.582. 
He tenido que recurrir a Copilot para saber cómo extraer el mes de una fecha*/


-- 26. Encuentra el promedio, la desviación estándar y varianza del total pagado.


SELECT AVG("amount") AS "Promedio", STDDEV("amount") AS "Desviacion_estandar", VARIANCE("amount") AS "Varianza"
FROM "payment";

-- Con este script, encontramos que el promedio es de 4,20, la desviación estándar, 2,36 y la varianza, 5,58.


-- 27. ¿Qué películas se alquilan por encima del precio medio?

WITH "Media_precio" AS (
	SELECT AVG("rental_rate") AS "Precio_medio"
	FROM "film"
)
SELECT "film"."title", "film"."rental_rate", "Media_precio"."Precio_medio"
FROM "film", "Media_precio" 
WHERE "rental_rate" > "Precio_medio";

-- Este script muestra que hay 659 películas, de un total de 1.000 con un precio de alquiler por encima de la media, que es 2,98.


-- 28. Muestra el id de los actores que hayan participado en más de 40 películas.

SELECT actor_id, COUNT(film_id) AS total_peliculas
FROM film_actor
GROUP BY actor_id
HAVING COUNT(film_id) > 40;

-- La consulta muestra que sólo 2 actores, de un total de 997, han participado en más de 40 películas. Sus id son 107 y 102.


-- 29. Obtener todas las películas y, si están disponibles en el inventario, mostrar la cantidad disponible.

SELECT "film"."title", COUNT("inventory"."inventory_id") AS "stock"
FROM "film"
LEFT JOIN "inventory"
ON "film"."film_id" = "inventory"."film_id"
GROUP BY "film"."film_id";

/*Esta consulta muestra los títulos de las 1.000 películas de la base de datos con su stock, incluyendo las 42 películas que no 
 están en el inventario*/

SELECT "film"."title", COUNT("inventory"."inventory_id") AS "stock"
FROM "film"
LEFT JOIN "inventory"
ON "film"."film_id" = "inventory"."film_id"
GROUP BY "film"."film_id"
HAVING COUNT("inventory"."inventory_id") = 0;


-- 30. Obtener los actores y el número de películas en las que ha actuado.

SELECT CONCAT("actor"."first_name", ' ', "actor"."last_name") AS "Nombre_actor", COUNT("film_actor"."film_id") AS "Total_Peliculas"
FROM "film_actor"
LEFT JOIN "actor"
ON "film_actor"."actor_id" = "actor"."actor_id"
GROUP BY "film_actor"."actor_id", "actor"."first_name", "actor"."last_name";

-- Este script muestra los 200 diferentes actores que aparecen en la tabla "film_actor" y el número de películas en que actuan.


/*31. Obtener todas las películas y mostrar los actores que han actuado en ellas, incluso si algunas películas no tienen 
 actores asociados.*/

SELECT "film"."title" AS "Titulo", CONCAT("actor"."first_name", ' ', "actor"."last_name")AS "Actor"
FROM "film"
LEFT JOIN "film_actor"
ON "film"."film_id" = "film_actor"."film_id"
FULL JOIN "actor"
ON "film_actor"."actor_id" = "actor"."actor_id"
ORDER BY "Titulo";

/* Esta consulta muestra tantas líneas por película como actores actúan en ellas. Se ha utilizado LEFT JOIN, porque se entiende
 que en las películas hay, al menos, un actor*/


/* 32. Obtener todos los actores y mostrar las películas en las que han actuado, incluso si algunos actores no han actuado 
en ninguna película.*/







33. Obtener todas las películas que tenemos y todos los registros de alquiler.

SELECT "film"."title", "rental"."rental_id"
FROM "film"
LEFT JOIN "inventory"
ON "film"."film_id" = "inventory"."film_id"
LEFT JOIN "rental"
ON "inventory"."inventory_id" = "rental"."inventory_id"
ORDER BY "film"."title";

-- Se muestran todas las películas y los "rental_id" de cada vez que han sido alquiladas.


-- 34. Encuentra los 5 clientes que más dinero se hayan gastado con nosotros.

SELECT CONCAT("customer"."first_name", ' ',"customer"."last_name") AS "cliente", SUM("payment"."amount") AS "total_gastado"
FROM "customer"
INNER JOIN "payment"
ON "customer"."customer_id" = "payment"."customer_id"
GROUP BY "payment"."customer_id", "customer"."first_name", "customer"."last_name"
ORDER BY "total_gastado" DESC 
LIMIT 5;

/* Esta consulta nos muestra que Karl Seal (221,55), Eleanor Hunt (216,54), Clara Shaw (195,58), Rhonda Kennedy (194,61) y
 Marion Snyder (194,61) son nuestros 5 mejors clientes*/


-- 35. Selecciona todos los actores cuyo primer nombre es 'Johnny'.

SELECT concat("first_name", ' ',"last_name") AS "Nombre_actor"
FROM "actor"
WHERE "first_name" = 'JOHNNY';

-- Con esta consulta, podemos ver que hay 2 actores con nombre 'Johnny", Johnny Lollobrigida y Johnny Cage
 

-- 36. Renombra la columna “first_name” como Nombre y “last_name” como Apellido.

ALTER TABLE "actor"
RENAME COLUMN "first_name" TO "Nombre";

ALTER TABLE "actor"
RENAME COLUMN "last_name" TO "Apellido";

/* No he conseguido encontrar en los apuntes cómo hacer esto, así que he recurrido a Copilot y he comprobado que el cambio
 se había realizado. A pesar de que los campos "first_name" y "las_name" aparecen en varias tablas (staff y customer), sólo he hecho 
 el cambio en la tabla "actor", para probar.
 */

-- 37. Encuentra el ID del actor más bajo y más alto en la tabla actor.

SELECT MIN("actor_id") AS "Menor_Id", MAX(actor_id) AS "Mayor_Id"
FROM "actor";

/* Con esta consulta, comprobamos que el id de actor más bajo es 1 y el más alto, 200, lo cual tiene sentido, porque la tabla 
 actor tiene 200 registros. */


38. Cuenta cuántos actores hay en la tabla “actor”.

SELECT COUNT(actor_id) AS "Número_actores"
FROM "actor";

-- Con este script comprobamos que hay 200 actores en la tabla "actor"

-- 39. Selecciona todos los actores y ordénalos por apellido en orden ascendente.

SELECT CONCAT("Apellido", ' ', "Nombre")
FROM "actor"
ORDER BY "Apellido" DESC;

/* Con este script se han mostrado los nombres y apellidos de los actores, ordenados por apellido en orden descendente,
teniendo en cuenta que hemos renombrado las 2 columnas. */


40. Selecciona las primeras 5 películas de la tabla “film”.

SELECT "film_id","title"
FROM "film"
LIMIT 5;

-- 41. Agrupa los actores por su nombre y cuenta cuántos actores tienen el mismo nombre. ¿Cuál es el nombre más repetido?
 
SELECT "Nombre", COUNT("Nombre") AS "repeticiones"
FROM "actor"
GROUP BY "Nombre" 
ORDER BY "repeticiones" DESC;

-- La consulta nos permite ver que "Kenneth", "Penelope" y "Julia" son los nombre más repetidos, con un total de 4 veces.


-- 42. Encuentra todos los alquileres y los nombres de los clientes que los realizaron.

SELECT "rental"."rental_id" AS "Alquiler", CONCAT("customer"."first_name", ' ', "customer"."last_name")
FROM "rental"
LEFT JOIN "customer"
ON "rental"."customer_id" = "customer"."customer_id";

-- Con esta consulta obtenemos el listado de todos los alquileres (16.044) junto al nombre de los clientes que los realizaron.


-- 43. Muestra todos los clientes y sus alquileres si existen, incluyendo aquellos que no tienen alquileres.

SELECT CONCAT("customer"."first_name", ' ',"customer"."last_name") AS "Cliente", "rental"."rental_id"
FROM "customer"
LEFT JOIN "rental"
ON "customer"."customer_id" = "rental"."customer_id"
ORDER BY "Cliente";

-- Esta consulta muestra los 599 clientes con tantas líneas como alquilere han realizado y el correspondiente id del alquiler

/* 44. Realiza un CROSS JOIN entre las tablas film y category. ¿Aporta valor esta consulta? ¿Por qué? Deja después de la consulta 
  la contestación.*/


SELECT *
FROM "film"
CROSS JOIN "category";

/* Esta consulta devuelve 16.000 filas, 16 por cada una de las 1.000 películas, añadiéndole cada vez una categoría diferente,
 lo cual no tiene sentido, porque aunque las películas pueden tener diversas categorías, es imposible que todas las películas
 tengan todas las categorías.*/


-- 45. Encuentra los actores que han participado en películas de la categoría 'Action'.

SELECT DISTINCT CONCAT("actor"."Nombre", ' ', "actor"."Apellido")	, "category"."name" AS "Nombre_categoría"
FROM "category"
JOIN "film_category"
ON "category"."category_id" = "film_category"."category_id"
JOIN "film"
ON "film_category"."film_id" = "film"."film_id"
JOIN "film_actor"
ON "film"."film_id" = "film_actor"."film_id"
JOIN "actor"
ON "film_actor"."actor_id" = "actor"."actor_id"
WHERE "category"."name" = 'Action';

-- Esta consulta muestra los 165 actores que aparecen en películas de acción


-- 46. Encuentra todos los actores que no han participado en películas.

SELECT CONCAT("actor"."Nombre", ' ', "actor"."Apellido") AS "Nombre_actor_sin_películas"
FROM "actor"
WHERE NOT EXISTS (
	SELECT 1
	FROM "film_actor"
	WHERE "actor"."actor_id" = "film_actor"."actor_id"
);

-- Esta consulta no devuelve nada, porque todos los actores han participado en al menos una película.


-- 47. Selecciona el nombre de los actores y la cantidad de películas en las que han participado.

SELECT CONCAT("actor"."Nombre", ' ', "actor"."Apellido") AS "Actor", COUNT("film_actor"."film_id") AS "Número_películas"
FROM "actor"
LEFT JOIN "film_actor"
ON "actor"."actor_id" = "film_actor"."actor_id"
GROUP BY "actor"."actor_id", "actor"."Nombre", "actor"."Apellido";

/* Esta consulta muestra los 200 actores de la tabla "actor" y el número de películas en las que participa, cosa que confirma
 que no hay ningún actor que no haya hecho al menos una película. */
 

/* 48. Crea una vista llamada “actor_num_peliculas” que muestre los nombres de los actores y el número de películas en las que 
 han participado.*/
 
CREATE VIEW "actor_num_peliculas" AS
SELECT CONCAT("actor"."Nombre", ' ', "actor"."Apellido") AS "Actor", COUNT("film_actor"."film_id") AS "Número_películas"
FROM "actor"
LEFT JOIN "film_actor"
ON "actor"."actor_id" = "film_actor"."actor_id"
GROUP BY "actor"."actor_id", "actor"."Nombre", "actor"."Apellido";

SELECT *
FROM "actor_num_peliculas";

-- Con este script se ha creado una tabla virtual con los mismos resultados que en el punto anterior.

 
-- 49. Calcula el número total de alquileres realizados por cada cliente.

SELECT CONCAT("customer"."first_name", ' ', "customer"."last_name") AS "Cliente", COUNT("rental"."rental_id") AS "Número_alquileres"
FROM "customer"
LEFT JOIN "rental"
ON "customer"."customer_id" = "rental"."customer_id"
GROUP BY "customer"."customer_id", "customer"."first_name", "customer"."last_name"
ORDER BY "Cliente";

-- Esta consulta muestra los clientes y el número de películas que han alquilado.


-- 50. Calcula la duración total de las películas en la categoría 'Action'.

SELECT "category"."name" AS "Categoría", SUM("film"."length") AS "Duración_total_Action"
FROM "film"
LEFT JOIN "film_category"
ON "film"."film_id" = "film_category"."film_id"
LEFT JOIN "category"
ON "film_category"."category_id" = "category"."category_id"
WHERE "category"."name" = 'Action'
GROUP BY "category"."name";

-- Esta consulta nos dice que las películas de acción duran en total 7.143 minutos.


-- 51. Crea una tabla temporal llamada “cliente_rentas_temporal” para almacenar el total de alquileres por cliente.
 
CREATE TEMPORARY TABLE "cliente_rentas_temporal" AS (
	SELECT CONCAT("customer"."first_name", ' ',"customer"."last_name") AS "Cliente", COUNT("rental"."rental_id") AS "Alquileres"
	FROM "customer"
		LEFT JOIN "rental"
	ON "customer"."customer_id" = "rental"."customer_id"
	GROUP BY "customer"."customer_id"
);

SELECT *
FROM "cliente_rentas_temporal";

/* Este script crea una tabla temporal con los nombres de los clientes y el total de alquileres que han realizado. Cerrando
 el programa, se comprueba que la tabla temporal desaparece.*/
 

-- 52. Crea una tabla temporal llamada “peliculas_alquiladas” que almacene las películas que han sido alquiladas al menos 10 veces.
 
CREATE TEMPORARY TABLE "peliculas_alquiladas" AS (
	SELECT "film"."title" AS "Película", COUNT("rental"."rental_id") AS "Número_alquileres"
	FROM "film"
	LEFT JOIN "inventory"
	ON "film"."film_id" = "inventory"."film_id"
	LEFT JOIN "rental"
	ON "inventory"."inventory_id" = "rental"."inventory_id"
	GROUP BY "film"."film_id"
	HAVING COUNT("rental"."rental_id") > 9
	);

SELECT *
FROM "peliculas_alquiladas";

/* Este script crea una tabla temporal con los nombres de las películas y el número de veces que se han alquilado, si este es mayor
 o igual a 10. Cerrando el programa, se comprueba que la tabla temporal desaparece.*/


/*53. Encuentra el título de las películas que han sido alquiladas por el cliente con el nombre ‘Tammy Sanders’ y que aún no 
 se han devuelto. Ordena los resultados alfabéticamente por título de película.*/


SELECT 
	"film"."title" AS "Película", 
	"rental"."return_date" AS "fecha_devolución", 
	CONCAT ("customer"."first_name", ' ',"customer"."last_name") AS "Cliente"
FROM "film"
LEFT JOIN "inventory"
ON "film"."film_id" = "inventory"."film_id"
LEFT JOIN "rental"
ON "inventory"."inventory_id" = "rental"."inventory_id"
LEFT JOIN "customer"
ON "rental"."customer_id" = "customer"."customer_id"
WHERE "customer"."first_name" = 'TAMMY' AND "customer"."last_name" = 'SANDERS' AND "rental"."return_date" IS NULL
ORDER BY "film"."title";

-- Esta consulta devuelve las 3 películas que Tammy Sanders aún no ha devuelto ("Lust lock", "Sleepy japanese" y "Trouble date")


/* 54. Encuentra los nombres de los actores que han actuado en al menos una película que pertenece a la categoría ‘Sci-Fi’. Ordena 
 los resultados alfabéticamente por apellido.*/

SELECT "Actor", "Categoría"
FROM(
	SELECT DISTINCT 
		"actor"."Nombre",
		"actor"."Apellido", 
		CONCAT ("actor"."Nombre", ' ', "actor"."Apellido") AS "Actor", 
		"category"."name" AS "Categoría"
	FROM "actor"
	INNER JOIN "film_actor"
	ON "actor"."actor_id" = "film_actor"."actor_id"
	INNER JOIN "film"
	ON "film_actor"."film_id" = "film"."film_id"
	INNER JOIN "film_category"
	ON "film"."film_id" = "film_category"."film_id"
	INNER JOIN "category"
	ON "film_category"."category_id" = "category"."category_id"
	WHERE "category"."name" = 'Sci-Fi'
	ORDER BY "Apellido", "Nombre"
) AS "subconsulta";


/* Esta consulta muestra los 166 actores que participan en películas de la categoría "Sci-Fi" ordenados por Apellido y Nombre. 
 En este caso, se puede prescindir del "al menos una". */


/* 55. Encuentra el nombre y apellido de los actores que han actuado en películas que se alquilaron después de que la película 
‘Spartacus Cheaper’ se alquilara por primera vez. Ordena los resultados alfabéticamente por apellido.*/

SELECT DISTINCT "actor"."actor_id",
	CONCAT("actor"."Nombre", ' ', "actor"."Apellido") AS "Nombre_actor"
FROM "actor"
INNER JOIN "film_actor"
ON "actor"."actor_id" = "film_actor"."actor_id"
INNER JOIN "film"
ON "film_actor"."film_id" = "film"."film_id"
INNER JOIN "inventory"
ON "film"."film_id" = "inventory"."film_id"
INNER JOIN "rental"
ON "inventory"."inventory_id" = "rental"."inventory_id"
WHERE "film"."title" IN (
	SELECT DISTINCT("film"."title")
	FROM "film"
	INNER JOIN "inventory"
	ON "film"."film_id" = "inventory"."film_id"
	INNER JOIN "rental"
	ON "inventory"."inventory_id" = "rental"."inventory_id"
	WHERE "rental"."rental_date" > (
		SELECT MIN("rental"."rental_date") AS "Fecha_inicial"
		FROM "rental"
		INNER JOIN "inventory"
		ON "rental"."inventory_id" = "inventory"."inventory_id"
		INNER JOIN "film"
		ON "inventory"."film_id" = "film"."film_id"
		WHERE "film"."title" = 'SPARTACUS CHEAPER'
))
ORDER BY "Nombre_actor";

/* Este script devuelve los 200 actores que actuaron en las 958 películas que se alquilaron después del 08/07/2005, que es la 
 fecha del primer alquiler de SPARTACUS CHEAPER, independientemente de si esa película también se alquiló antes del 08/07/2005. Con
 la primera subconsulta construida, encuentro la fecha del primer alquiler de SPARTACUS CHEAPER, con la segunda subconsulta
 obtengo las peliculas alquiladas después de esa fecha y la consulta principal me da los nombres de los actores que actuaron
 en esas películas. */


-- 56. Encuentra el nombre y apellido de los actores que no han actuado en ninguna película de la categoría ‘Music’.

SELECT DISTINCT "actor"."actor_id", 
	CONCAT("actor"."Nombre", ' ', "actor"."Apellido") AS "Actor"
FROM "actor"
INNER JOIN "film_actor"
ON "actor"."actor_id" = "film_actor"."actor_id"
INNER JOIN "film"
ON "film_actor"."film_id" = "film"."film_id"
WHERE "actor"."actor_id" NOT IN (
	SELECT "actor"."actor_id"
	FROM "actor"
	INNER JOIN "film_actor"
	ON "actor"."actor_id" = "film_actor"."actor_id"
	INNER JOIN "film"
	ON "film_actor"."film_id" = "film"."film_id"
	INNER JOIN "film_category"
	ON "film"."film_id" = "film_category"."film_id"
	INNER JOIN "category"
	ON "film_category"."category_id" = "category"."category_id"
	WHERE "category"."name" = 'Music'
)
ORDER BY "Actor";

-- Esta consulta devuelve los 56 actores que no han actuado nunca en una película de la categoría 'Music'


-- 51 películas con categoría = Music

SELECT "film"."title", "category"."name"
FROM "film"
INNER JOIN "film_category"
ON "film"."film_id" = "film_category"."film_id"
INNER JOIN "category"
ON "film_category"."category_id" = "category"."category_id"
WHERE "category"."name" <> 'Music';

-- Este script devuelve las 949 películas cuya categoría no es "Music"


-- 57. Encuentra el título de todas las películas que fueron alquiladas por más de 8 días.

SELECT DISTINCT"film"."title", "rental"."return_date" - "rental"."rental_date" AS "Duración_Alquiler"
FROM "film"
INNER JOIN "inventory"
ON "film"."film_id" = "inventory"."film_id"
INNER JOIN "rental"
ON "inventory"."inventory_id" = "rental"."inventory_id"
WHERE "rental"."return_date"-"rental"."rental_date" > INTERVAL '8 days'
ORDER BY "film"."title";

/* Esta consulta devuelve las 2.662 películas que fueron alquiladas por más de 8 días. Aquí he utilizado la ayuda de Copilot
 para la condición, puesto que no he encontrado en el material cómo restar y cómo comparar el resultado de restar fechas con
 un número entero. */


-- 58. Encuentra el título de todas las películas que son de la misma categoría que ‘Animation’.

SELECT "film"."title", "category"."name"
FROM "film"
INNER JOIN "film_category"
ON "film"."film_id" = "film_category"."film_id"
INNER JOIN "category"
ON "film_category"."category_id" = "category"."category_id"
WHERE "category"."name" = 'Animation';

-- Esta consulta devuelve las 66 películas cuya categoría es "Animation"


/* 59. Encuentra los nombres de las películas que tienen la misma duración que la película con el título ‘Dancing Fever’. Ordena 
 los resultados alfabéticamente por título de película.*/

SELECT title, length
FROM film 
WHERE length = (
	select length
	FROM film
	WHERE title = 'DANCING FEVER'
)
ORDER BY title;

-- *Esta consulta devuelve los nombres de las ocho películas que duran 144 minutos, que es la duración de 'Dancing Fever'


/* 60. Encuentra los nombres de los clientes que han alquilado al menos 7 películas distintas. Ordena los resultados alfabéticamente
 por apellido.*/

SELECT "customer"."first_name", "customer"."last_name", COUNT(DISTINCT("inventory"."film_id")) AS Peliculas_Alquiladas
FROM "customer"
INNER JOIN "rental"
ON "customer"."customer_id" = "rental"."customer_id"
INNER JOIN "inventory"
ON "rental"."inventory_id" = "inventory"."inventory_id"
GROUP BY "customer"."customer_id"
HAVING COUNT(DISTINCT("inventory"."film_id")) > 6
ORDER BY "customer"."last_name";

-- Esta consulta muestra que todos los clientes (599) han alquilado al menos 7 películas distintas.


/* 61. Encuentra la cantidad total de películas alquiladas por categoría y muestra el nombre de la categoría junto con el 
recuento de alquileres.*/

WITH Alquileres_Categoria AS (
	SELECT "rental"."rental_id" AS Alquiler, "category"."name" AS Categoria
	FROM "rental"
	JOIN "inventory"
	ON "rental"."inventory_id" = "inventory"."inventory_id"
	JOIN "film"
	ON "inventory"."film_id" = "film"."film_id"
	JOIN "film_category"
	ON "film"."film_id" = "film_category"."film_id"
	JOIN "category"
	ON "film_category"."category_id" = "category"."category_id"
)
SELECT Categoria, COUNT(Alquiler) AS "Total_Alquileres"
FROM Alquileres_Categoria
GROUP BY Categoria;

-- Esta consulta muestra cuántas veces han sido alquiladas películas de cada una de las 16 categorías.


-- 62. Encuentra el número de películas por categoría estrenadas en 2006.

SELECT "category"."name" AS "Categoria", COUNT("film"."film_id")
FROM "category"
INNER JOIN "film_category"
ON "category"."category_id" = "film_category"."category_id"
INNER JOIN "film"
ON "film_category"."film_id" = "film"."film_id"
WHERE "film"."release_year" = 2006
GROUP BY "category"."category_id";

-- Esta consulta muestra el número de películas estrenadas en 2006 agrupadas por categoría


-- 63. Obtén todas las combinaciones posibles de trabajadores con las tiendas que tenemos.

SELECT CONCAT("staff"."first_name", ' ', "staff"."last_name") AS "Empleado"  , "store"."store_id" AS "Tienda"
FROM "staff"
CROSS JOIN "store";

-- El resultado son 4 registros (2 empleados, 2 tiendas)


/* 64. Encuentra la cantidad total de películas alquiladas por cada cliente y muestra el ID del cliente, su nombre y apellido junto con 
la cantidad de películas alquiladas.*/

SELECT 	"customer"."customer_id" AS "ID_Cliente", 
		"customer"."first_name" AS "Nombre_Cliente",
		"customer"."last_name" AS "Apellido_Cliente",
		COUNT("rental"."rental_id") AS "Total_Peliculas_Alquiladas"
FROM "customer"
JOIN "rental"
ON "customer"."customer_id" = "rental"."customer_id"
GROUP BY "customer"."customer_id", "customer"."first_name", "customer"."last_name"
ORDER BY "customer"."last_name";

-- Este script muestra los 599 clientes y el número de películas que han alquilado.







