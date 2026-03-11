-- 5. Ordena las películas por duración de forma ascendente.

SELECT "title", "length"
FROM "film"
ORDER BY "length" ASC;

-- Con este script se puede observar que la película más larga dura 185 minutos y la más corta, 46.



-- 11. Encuentra lo que costó el antepenúltimo alquiler ordenado por día.

SELECT "payment_date", "amount", "payment_id"
FROM "payment"
ORDER BY "payment_date" DESC
OFFSET 2 LIMIT 1;

/*Al ejecutar el script, observamos que el último día de ventas registradas fue el 14/02/06
 y que el antepenúltimo alquiler corresponde al payment_id número 302, que costó 0,99 */


-- 25. Averigua el número de alquileres registrados por mes.

SELECT EXTRACT(MONTH FROM "rental_date") AS "mes", COUNT("rental_id")
FROM "rental"
GROUP BY "mes";

/* El resultado nos muestra que julio es el mes en que más películas se alquilan, con un total de 6.709, y febrero en el que
menos, con un total de 182.*/



-- 39. Selecciona todos los actores y ordénalos por apellido en orden ascendente.

SELECT CONCAT("Apellido", ' ', "Nombre")
FROM "actor"
ORDER BY "Apellido" ASC;

/* Con este script se han mostrado los nombres y apellidos de los actores, ordenados por apellido en orden ascendente,
teniendo en cuenta que hemos renombrado las 2 columnas. */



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
WHERE "rental"."rental_date" > (
	SELECT MIN("rental"."rental_date") AS "Fecha_inicial"
	FROM "rental"
	INNER JOIN "inventory"
	ON "rental"."inventory_id" = "inventory"."inventory_id"
	INNER JOIN "film"
	ON "inventory"."film_id" = "film"."film_id"
	WHERE "film"."title" = 'SPARTACUS CHEAPER'
)
ORDER BY "Nombre_actor";

/* Este script devuelve los 200 actores que actuaron en las 958 películas que se alquilaron después del 08/07/2005, que es la 
 fecha del primer alquiler de SPARTACUS CHEAPER */


/* 64. Encuentra la cantidad total de películas alquiladas por cada cliente y muestra el ID del cliente, su nombre y apellido junto con 
la cantidad de películas alquiladas.*/

SELECT 	"customer"."customer_id" AS "ID_Cliente", 
		"customer"."first_name" AS "Nombre_Cliente",
		"customer"."last_name" AS "Apellido_Cliente",
		COUNT("rental"."rental_id") AS "Total_Peliculas_Alquiladas"
FROM "customer"
LEFT JOIN "rental"
ON "customer"."customer_id" = "rental"."customer_id"
GROUP BY "customer"."customer_id", "customer"."first_name", "customer"."last_name"
ORDER BY "customer"."last_name";

-- Este script muestra los 599 clientes y el número de películas que han alquilado.







