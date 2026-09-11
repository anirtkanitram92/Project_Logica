-- CONSULTA 2: Muestra los nombres de todas las películas con una clasificación por edades de ‘Rʼ.

select
	f.title 
from film f
where f.rating ='R';

-- CONSULTA 3: Encuentra los nombres de los actores que tengan un “actor_idˮ entre 30 y 40.

select
	a.first_name
from actor a 
where a.actor_id between 30 and 40;

-- CONSULTA 4: Obtén las películas cuyo idioma coincide con el idioma original.
-- este ejercicio no se puede realizar, ya que la columna para idioma original esta vacía y la columna idioma es siempre "1"

-- CONSULTA 5: Ordena las películas por duración de forma ascendente.

select 
	f.title, 
	f.length 
from film f 
order by 
	f.length;

-- CONSULTA 6: Encuentra el nombre y apellido de los actores que tengan ‘Allenʼ en su apellido.
--Nota: todos los nombres y apellidos están en mayúsculas, por lo que con "Allen" no se encontraría nada

select 
	a.first_name ,
	a.last_name 
from actor a 
where a.last_name like '%ALLEN%';

-- CONSULTA 7: Encuentra la cantidad total de películas en cada clasificación de la tabla “filmˮ y muestra la clasificación junto con el recuento.
-- Nota: Asumo que con clasificación se refieren al "rating" (calificación)

select 
	f.rating ,
	count(f.rating)
from film f 
group by f.rating;

-- CONSULTA 8: Encuentra el título de todas las películas que son ‘PG13ʼ o tienen una duración mayor a 3 horas en la tabla film.

select 
	f.title ,
	f.rating ,
	f.length 
from film f 
where f.rating = 'PG-13' or f.length >180;

-- CONSULTA 9:  Encuentra la variabilidad de lo que costaría reemplazar las películas.
-- Nota : Asumo que con variabilidad se refiere a la desviación estándar del coste de reemplazo.

select
	stddev (f.replacement_cost)
from film f ;

-- CONSULTA 10: Encuentra la mayor y menor duración de una película de nuestra BBDD.

select
	min (f.length ),
	max (f.length )
from film f;

-- CONSULTA 11: Encuentra lo que costó el antepenúltimo alquiler ordenado por día.

select
	r.rental_id,
	r.rental_date,
	p.amount 
from rental r 
join payment p on r.rental_id = p.rental_id 
order by r.rental_date desc
limit 1 offset 2;

-- CONSULTA 12:  Encuentra el título de las películas en la tabla “filmˮ que no sean ni ‘NC17ʼ ni ‘Gʼ en cuanto a su clasificación

select
	f.title,
	f.rating 
from film f 
where f.rating <>'NC-17'and f.rating <> 'G';

-- CONSULTA 13: Encuentra el promedio de duración de las películas para cada clasificación de la tabla film y muestra la clasificación junto con el promedio de duración.

select
	f.rating,
	AVG(f.length ) as promedio_duracion 
from film f 
group by f.rating;

-- CONSULTA 14: Encuentra el título de todas las películas que tengan una duración mayor a 180 minutos.

select
	f.title,
	f.length 
from film f 
where f.length >180;

-- CONSULTA 15:  ¿Cuánto dinero ha generado en total la empresa?

select
	SUM(amount)
from payment p;

-- CONSULTA 16: Muestra los 10 clientes con mayor valor de id

select
	c.customer_id 
from customer c 
order by c.customer_id desc
limit 10;

-- CONSULTA 17: Encuentra el nombre y apellido de los actores que aparecen en la película con título ‘Egg Igbyʼ.

select
	f2.title,
	a.first_name,
	a.last_name
from film_actor fa
join actor a 
	on fa.actor_id =a.actor_id 
join film f2 
	on f2.film_id = fa.film_id 
where fa.film_id =
	(select
		f.film_id
	from film f 
	where f.title = 'EGG IGBY');

-- CONSULTA 18: Selecciona todos los nombres de las películas únicos.
-- Nota: no sé si esto es lo que quieren porque en realidad en la tabla Film no hay duplicados...

select distinct f.title 
from film f ;

-- CONSULTA 19:  Encuentra el título de las películas que son comedias y tienen una duración mayor a 180 minutos en la tabla “filmˮ.

select
	c."name",
	f.title,
	f.length 
from film f 
join film_category fc 
	on f.film_id =fc.film_id 
join category c 
	on fc.category_id = c.category_id 
where f.length >180 and c.category_id =
	(select
		c.category_id 
	from category c 
	where c.name = 'Comedy');

-- CONSULTA 20:  Encuentra las categorías de películas que tienen un promedio de duración superior a 110 minutos y muestra el nombre de la categoría junto con el promedio de duración.

select
	c."name",
	AVG(f.length ) as promedio_duracion
from film f 
join film_category fc 
	on f.film_id = fc.film_id 
join category c 
	on fc.category_id = c.category_id
group by c."name"
having avg(f.length ) > 110;

-- CONSULTA 21: ¿Cuál es la media de duración del alquiler de las películas?

select
	avg(f.rental_duration)
from film f;

-- CONSULTA 22: Crea una columna con el nombre y apellidos de todos los actores y actrices.

select
	concat( a.first_name,' ',a.last_name) as nombre_completo
from actor a ;

-- CONSULTA 23: Números de alquiler por día, ordenados por cantidad de alquiler de forma descendente.

select
	r.rental_date,
	count(r.rental_date )
from rental r 
group by r.rental_date 
order by count(r.rental_date) desc;

-- CONSULTA 24:  Encuentra las películas con una duración superior al promedio.

select
	f.title,
	f.length 
from film f 
where f.length > 
	(select 
		avg(fi.length )
	from film fi);

-- CONSULTA 25:Averigua el número de alquileres registrados por mes.

select
	extract (month from r.rental_date) as Mes,
	count(rental_id) as numero_alquileres
from rental r
group by extract (month from r.rental_date);


-- CONSULTA 26: Encuentra el promedio, la desviación estándar y varianza del total pagado.

select
	avg(p.amount) as promedio,
	stddev(p.amount) as desviacion_estandar,
	variance(p.amount)as varianza
from payment p;

-- CONSULTA 27: ¿Qué películas se alquilan por encima del precio medio?

select 
	f.title,
	f.rental_rate 
from film f 
where f.rental_rate >
	(select 
		avg(rental_rate)
		from film)
order by f.rental_rate;

-- CONSULTA 28: Muestra el id de los actores que hayan participado en más de 40 películas.

select
	fa.actor_id,
	count(fa.film_id )
from film_actor fa 
group by actor_id
having count(fa.film_id )>40;

-- CONSULTA 29: Obtener todas las películas y, si están disponibles en el inventario, mostrar la cantidad disponible.

select
	f.title,
	count(i.inventory_id)
from film f 
join inventory i 
	on f.film_id = i.film_id
group by f.title
order by f.title;

--CONSULTA 30: Obtener los actores y el número de películas en las que ha actuado.

select
	a.actor_id,
	a.first_name,
	a.last_name,
	count(fa.film_id )
from actor a 
join film_actor fa 
	on a.actor_id = fa.actor_id 
group by a.actor_id
order by a.actor_id ;

-- CONSULTA 31: Obtener todas las películas y mostrar los actores que han actuado en ellas, incluso si algunas películas no tienen actores asociados.

select
	f.film_id,
	f.title,
	a.first_name, 
	a.last_name 
from film f 
join film_actor fa 
	on f.film_id =fa.film_id 
join actor a 
	on fa.actor_id = a.actor_id
order by f.film_id ;

-- CONSULTA 32: Obtener todos los actores y mostrar las películas en las que han actuado, incluso si algunos actores no han actuado en ninguna película.

select
	a.actor_id,
	concat(a.first_name,' ', a.last_name) as Actor,
	f.title 
from actor a 
join film_actor fa 
	on a.actor_id = fa.actor_id
join film f 
	on fa.film_id = f.film_id
order by a.actor_id;

-- CONSULTA 33: Obtener todas las películas que tenemos y todos los registros de alquiler.

select
	f.film_id,
	f.title,
	count (r.rental_id ) as Recuento_alquileres
from film f 
join inventory i 
	on f.film_id = i.inventory_id 
join rental r 
	on i.inventory_id = r.inventory_id
group by f.film_id 
order by f.film_id;

-- CONSULTA 34: Encuentra los 5 clientes que más dinero se hayan gastado con nosotros.

select
	c.customer_id,
	concat(c.first_name,' ',c.last_name) as Cliente,
	count(r.rental_id )
from customer c 
join rental r 
	on c.customer_id = r.customer_id
group by c.customer_id
order by count(r.rental_id) desc
limit 5;

-- CONSULTA 35: Selecciona todos los actores cuyo primer nombre es 'Johnny'

select
	concat(a.first_name,' ', a.last_name )
from actor a 
where a.first_name like 'JOHNNY%';

-- CONSULTA 36: Renombra la columna “first_nameˮ como Nombre y “last_nameˮ como Apellido.

select
	a.first_name as Nombre,
	a.last_name  as Apellido
from actor a;

-- CONSULTA 37: Encuentra el ID del actor más bajo y más alto en la tabla actor.
-- Nota: entiendo que se refieren al ID y no a la estatura de los actores ya que no se facilita este dato

select
	min(a.actor_id ),
	max (a.actor_id )
from actor a;

-- CONSULTA 38: Cuenta cuántos actores hay en la tabla “actorˮ

select
	count(a.actor_id)
from actor a;

-- CONSULTA 39:  Selecciona todos los actores y ordénalos por apellido en orden ascendente.

select 
	concat(a.first_name,' ', a.last_name)
from actor a 
order by a.last_name asc;

-- CONSULTA 40: Selecciona las primeras 5 películas de la tabla “filmˮ.

select
	f.film_id, 
	f.title 
from film f 
limit 5;

-- CONSULTA 41: Agrupa los actores por su nombre y cuenta cuántos actores tienen el mismo nombre. ¿Cuál es el nombre más repetido?

select 
	a.first_name, 
	count (a.first_name) as Conteo
from actor a 
group by a.first_name 
order by Conteo desc;


--CONSULTA 42: Encuentra todos los alquileres y los nombres de los clientes que los realizaron.

select 
	r.rental_id ,
	concat(c.first_name ,' ',c.last_name ) as Cliente
from rental r 
join customer c 
	on r.customer_id = c.customer_id;

-- CONSULTA 43: Muestra todos los clientes y sus alquileres si existen, incluyendo aquellos que no tienen alquileres.

select 
	concat(c.first_name ,' ',c.last_name ) as Cliente,
	r.rental_id
from customer c 
left join rental r 
	on c.customer_id = r.customer_id
order by Cliente, r.rental_id ;

-- CONSULTA 44: Realiza un CROSS JOIN entre las tablas film y category. ¿Aporta valor esta consulta? ¿Por qué? Deja después de la consulta la contestación.

select *
from  film	f
cross join category c;

-- RESPUESTA: no, no aporta valor dado que asi creamos un registro por cada película y género, lo cual no tiene sentido. Ya que las películas tendrán un género o varios específicos, pero no todos al mismo tiempo.

-- CONSULTA 45: Encuentra los actores que han participado en películas de la categoría 'Action'.

select
	concat(a.first_name, ' ', a.last_name),
	C."name" 
from film f
join film_category fc 
	on f.film_id = fc.film_id
join category c 
	on fc.category_id = c.category_id
join film_actor fa 
	on f.film_id = fa.film_id
join actor a 
	on fa.actor_id = a.actor_id
where c."name" ='Action';

-- CONSULTA 46:	Encuentra todos los actores que no han participado en películas.

select
    a.actor_id,
    concat (a.first_name, ' ', a.last_name) as Actor
from actor a 
left join film_actor fa 
	on a.actor_id = fa.actor_id 
where fa.film_id is null;

-- CONSULTA 47: Selecciona el nombre de los actores y la cantidad de películas en las que han participado

select 
	concat(a.first_name , ' ', a.last_name ) as Actor,
	count(fa.film_id ) as Cantidad_peliculas
from actor a 
join film_actor fa 
	on a.actor_id = fa.actor_id 
group by Actor;

-- CONSULTA 48: Crea una vista llamada “actor_num_peliculasˮ que muestre los nombres de los actores y el número de películas en las que han participado.

create view actor_num_peliculas as
select
    concat(a.first_name, ' ', a.last_name) as actor,
    count(fa.film_id) as num_peliculas
from actor a
left join film_actor fa 
	on a.actor_id = fa.actor_id
group by a.actor_id, a.first_name, a.last_name;

select*
from actor_num_peliculas;

-- CONSULTA 49: Calcula el número total de alquileres realizados por cada cliente.

select 
	concat(c.first_name ,' ', c.last_name )as Cliente,
	count(r.rental_id ) as Num_Alquileres
from rental r 
join customer c 
	on r.customer_id = c.customer_id
group by Cliente
order by num_alquileres desc;

-- CONSULTA 50: Calcula la duración total de las películas en la categoría 'Action'.

select 
	c."name" ,
	SUM(f.length ) as duracion
from film f
join film_category fc 
	on f.film_id = fc.film_id 
join category c 
	on fc.category_id = c.category_id
group by c."name" 
having c."name" = 'Action';

-- CONSULTA 51: Crea una tabla temporal llamada “cliente_rentas_temporalˮ para almacenar el total de alquileres por cliente.

create temporary table cliente_rentas_temporal as
select 
	concat(c.first_name ,' ', c.last_name )as Cliente,
	count(r.rental_id ) as Num_Alquileres
from rental r 
join customer c 
	on r.customer_id = c.customer_id
group by Cliente;


-- CONSULTA 52: Crea una tabla temporal llamada “peliculas_alquiladasˮ que almacene las películas que han sido alquiladas al menos 10 veces.

create temporary table peliculas_alquiladas as
select 
	f.title as pelicula,
	count(r.rental_id ) as num_alquileres
from film f 
join inventory i 
	on f.film_id = i.film_id
join rental r 
	on i.inventory_id = r.inventory_id
group by pelicula 
having count(r.rental_id )>=10
order by num_alquileres ;

-- CONSULTA 53: Encuentra el título de las películas que han sido alquiladas por el cliente 
--con el nombre ‘Tammy Sandersʼ y que aún no se han devuelto. Ordena 
--los resultados alfabéticamente por título de película.

select
	f.title,
	concat(c.first_name ,' ', c.last_name ) as Cliente
from film f 
left join inventory i 
	on f.film_id = i.film_id 
join rental r 
	on i.inventory_id = r.inventory_id 
join customer c 
	on r.customer_id = c.customer_id
where concat(c.first_name ,' ', c.last_name )= 'TAMMY SANDERS' and r.return_date is null;

-- CONSULTA 54:  Encuentra los nombres de los actores que han actuado en al menos una 
--película que pertenece a la categoría ‘Sci-Fiʼ. Ordena los resultados 
--alfabéticamente por apellido

select
    concat(a.first_name, ' ', a.last_name) as Actor,
    count(fa.film_id) as Num_peliculas_scifi
from actor a
join film_actor fa 
	on a.actor_id = fa.actor_id
join film_category fc 
	on fa.film_id = fc.film_id
join category c 
	on fc.category_id = c.category_id
where c.name = 'Sci-Fi'
group by a.actor_id, a.first_name, a.last_name
order by a.last_name asc, a.first_name asc;

-- CONSULTA 55: Encuentra el nombre y apellido de los actores que han actuado en 
--películas que se alquilaron después de que la película ‘Spartacus 
--Cheaperʼ se alquilara por primera vez. Ordena los resultados 
--alfabéticamente por apellido

select distinct
	a.first_name, 
	a.last_name 
from rental r 
join inventory i 
	on r.inventory_id = i.inventory_id
join film f
	on i.film_id = f.film_id
join film_actor fa 
	on f.film_id = fa.film_id 
join actor a 
	on fa.actor_id = a.actor_id
where r.rental_date >
	(select
		r.rental_date 
		from rental r 
	join inventory i 
		on r.inventory_id = i.inventory_id
	join film f
		on i.film_id = f.film_id
	join film_actor fa 
		on f.film_id = fa.film_id 
	join actor a 
		on fa.actor_id = a.actor_id 
	where f.title ='SPARTACUS CHEAPER'
	order by r.rental_date 
	limit 1)
order by a.last_name ;


-- CONSULTA 56: Encuentra el nombre y apellido de los actores que no han actuado en ninguna película de la categoría ‘Musicʼ.

select distinct
	a.first_name, 
	a.last_name 
from film f
join film_actor fa 
	on f.film_id = fa.film_id 
join actor a 
	on fa.actor_id = a.actor_id
join film_category fc 
	on f.film_id = fc.film_id 
join category c 
	on fc.category_id = c.category_id 
where c."name" not like 'Music'
order by a.last_name ;

-- CONSULTA 57: Encuentra el título de todas las películas que fueron alquiladas por más de 8 días.

select
	f.title, 
	r.return_date - r.rental_date as duracion
from film f 
join inventory i 
	on f.film_id = i.film_id 
join rental r 
	on i.inventory_id = r.inventory_id 
where r.return_date - r.rental_date > interval '8 days'
order by duracion;

-- CONSULTA 58: Encuentra el título de todas las películas que son de la misma categoría que ‘Animationʼ.

select 
	f.title
from film f
join film_category fc
    on f.film_id = fc.film_id
where fc.category_id = (
    select 
    	c.category_id
    from category c
    where c.name = 'Animation');

-- CONSULTA 59: Encuentra los nombres de las películas que tienen la misma duración 
--que la película con el título ‘Dancing Feverʼ. Ordena los resultados 
--alfabéticamente por título de película.

select 
	f.title 
from film f 
where f.length = (
	select
		f.length
	from film f 
	where f.title = 'DANCING FEVER')
and f.title <> 'DANCING FEVER'
order by f.title;

-- CONSULTA 60:  Encuentra los nombres de los clientes que han alquilado al menos 7 
-- películas distintas. Ordena los resultados alfabéticamente por apellido.

select 
    c.first_name,
    c.last_name,
    count (distinct i.film_id)
from customer c
join rental r 
	on c.customer_id = r.customer_id
join inventory i 
	on r.inventory_id = i.inventory_id
group by c.customer_id, c.first_name, c.last_name
having count (distinct i.film_id) >= 7
order by c.last_name;

-- CONSULTA 61:Encuentra la cantidad total de películas alquiladas por categoría y 
--muestra el nombre de la categoría junto con el recuento de alquileres.

select 
c."name" ,
count (r.rental_id) as recuento_alquileres
from rental r 
join inventory i 
	on r.inventory_id = i.inventory_id 
join film_category fc 
	on i.film_id = fc.film_id 
join category c
	on fc.category_id = c.category_id 
group by c."name" 
order by recuento_alquileres desc;

-- consulta 62: Encuentra el número de películas por categoría estrenadas en 2006.

select 
	c.name,
	count(f.film_id )
from film f 
join film_category fc 
	on f.film_id = fc.film_id 
join category c 
	on fc.category_id = c.category_id 
where f.release_year = 2006
group by c."name" 
order by c.name;

-- CONSULTA 63: Obtén todas las combinaciones posibles de trabajadores con las tiendas que tenemos.

select
	s2.store_id, 
	s.first_name 
from store s2 
cross join staff s;

-- CONSULTA 64: Encuentra la cantidad total de películas alquiladas por cada cliente y 
--muestra el ID del cliente, su nombre y apellido junto con la cantidad de 
--películas alquiladas.

select 
	c.customer_id ,
	concat(c.first_name ,' ', c.last_name ) as Cliente,
	count(r.rental_id )
from rental r 
join customer c 
	on r.customer_id = c.customer_id 
group by c.customer_id 
order by c.customer_id;




