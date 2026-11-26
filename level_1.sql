-- Задание 3. Проверка содержимого таблиц

SELECT * FROM ship;
SELECT * FROM loading_place;
SELECT * FROM cargo;
SELECT * FROM loading;

SELECT loading.id, 
	loading.quantity, 
	cargo.price, 
	loading.total_cost, 
	loading.quantity * cargo.price AS expected_cost
FROM loading
INNER JOIN cargo ON loading.cargo_id = cargo.id
WHERE loading.quantity * cargo.price != loading.total_cost;

UPDATE loading
SET total_cost = loading.quantity * cargo.price
FROM cargo
WHERE loading.cargo_id = cargo.id;


-- Задание 4. 

SELECT DISTINCT name, discount FROM ship;
SELECT DISTINCT home_port FROM ship;
SELECT DISTINCT port FROM loading_place;

-- Задание 5. 

SELECT name, price FROM cargo
WHERE  max_quantity < 500;

SELECT port FROM loading_place 
WHERE name LIKE '%N%' OR fee_percent > 5;

SELECT name FROM ship
WHERE home_port = 'Одесса';

-- Задание 6.

SELECT loading.id, loading.loading_date, ship.name, loading.total_cost FROM loading
INNER JOIN ship ON loading.ship_id = ship.id
ORDER BY loading.loading_date, ship.name;

SELECT ship.name AS ship_name, loading.loading_date, loading_place.name AS place_name, cargo.name AS cargo_name FROM loading
INNER JOIN ship ON loading.ship_id = ship.id
INNER JOIN loading_place ON loading.loading_place_id = loading_place.id
INNER JOIN cargo ON loading.cargo_id = cargo.id;

-- Задание 7.

SELECT DISTINCT ship.name AS ship_name, loading_place.port, loading_place.name AS place_name FROM loading 
INNER JOIN ship ON loading.ship_id = ship.id
INNER JOIN loading_place ON loading.loading_place_id = loading_place.id
WHERE ship.home_port != loading_place.port AND loading_place.fee_percent > 3
ORDER BY loading_place.port;

SELECT DISTINCT ship.name AS ship_name, ship.home_port, loading_place.port FROM loading
INNER JOIN ship ON loading.ship_id = ship.id
INNER JOIN loading_place ON loading.loading_place_id = loading_place.id
WHERE loading.total_cost > 50000 AND EXTRACT(MONTH FROM loading.loading_date) < 4;

SELECT DISTINCT cargo.name AS cargo_name, cargo.price FROM loading
INNER JOIN ship ON loading.ship_id = ship.id
INNER JOIN cargo ON loading.cargo_id = cargo.id
INNER JOIN loading_place ON loading.loading_place_id = loading_place.id
WHERE ship.name = 'Генуя' AND loading_place.fee_percent > 2;

WITH suitable_ships AS (
	SELECT ship.id FROM loading
	INNER JOIN ship ON loading.ship_id = ship.id
	INNER JOIN loading_place ON loading.loading_place_id = loading_place.id
	GROUP BY ship.id
	HAVING COUNT(DISTINCT loading_place.port) > 1
)
SELECT DISTINCT ship.name AS ship_name,
                loading_place.port AS port_name
FROM loading
INNER JOIN ship ON loading.ship_id = ship.id
INNER JOIN loading_place ON loading.loading_place_id = loading_place.id
WHERE ship.id IN (SELECT id FROM suitable_ships);

-- Задание 8.

UPDATE loading 
SET total_cost = loading.quantity * cargo.price * (1 - ship.discount/100.0)
FROM ship, cargo
WHERE ship.id = loading.ship_id AND cargo.id = loading.cargo_id;

SELECT * FROM loading;

-- Задание 9.

ALTER TABLE loading
ADD COLUMN fee_amount NUMERIC(10, 2);

UPDATE loading
SET fee_amount = total_cost * loading_place.fee_percent / 100.0
FROM loading_place
WHERE loading_place.id = loading.loading_place_id;

SELECT * FROM loading;

