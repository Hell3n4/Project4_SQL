--1. Escribe una consulta que recupere los Vuelos (flights) y su identificador que figuren con status On Time.
SELECT 
	flight_id
	,status
FROM flights 
WHERE
status = 'On Time' ;
--2. Escribe una consulta que extraiga todas las columnas de la tabla bookings y refleje todas las reservas que han supuesto una cantidad total mayor a 1.000.000 (Unidades monetarias). Nota: las tablas son públicas de Rusia, por tanto son Rublos sus unidades monetarias
SELECT *
FROM bookings 
WHERE total_amount >= 1000000;

--3. Escribe una consulta que extraiga todas las columnas de los datos de los modelos de aviones disponibles (aircraft_data). Puede que os aparezca en alguna actualización como "aircrafts_data", revisad las tablas y elegid la que corresponda.
SELECT *
FROM aircrafts_data ;

--4. Con el resultado anterior visualizado previamente, escribe una consulta que extraiga los identificadores de vuelo que han volado con un Boeing 737. (Código Modelo Avión = 733)
SELECT aircraft_code, model
FROM aircrafts_data 
WHERE model->>'en' LIKE '%Boeing 737%';

--5. Escribe una consulta que te muestre la información detallada de los tickets que han comprado las personas que se llaman Irina.
SELECT *
FROM tickets
WHERE passenger_name LIKE '%IRINA%';

--6. Mostrar las ciudades con más de un aeropuerto.
SELECT count (city) AS Num_ciudades, city
FROM airports_data
GROUP BY city
HAVING count(city) >1;
--7. Mostrar el número de vuelos por modelo de avión.
SELECT count(f.flight_id) AS total_vuelos, model
FROM flights f JOIN aircrafts_data ad
 on f.aircraft_code = ad.aircraft_code
GROUP BY ad.model;
--8. Reservas con más de un billete (varios pasajeros).
SELECT book_ref, count(*) AS num_pasajeros
FROM tickets
GROUP BY book_ref
HAVING count(*) > 1;

--9. Vuelos con retraso de salida superior a una hora.
SELECT *, (actual_departure - scheduled_departure) AS retraso
FROM flights
WHERE (actual_departure - scheduled_departure) > INTERVAL '1 hour';
