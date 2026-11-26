-- Задание 10.

SELECT ship.name FROM ship
WHERE ship.id NOT IN (
	SELECT ship.id FROM loading
	INNER JOIN ship ON loading.ship_id = ship.id
	INNER JOIN loading_place ON loading.loading_place_id = loading_place.id
	WHERE loading_place.port = 'Владивосток'
);

SELECT cargo.name FROM cargo
WHERE cargo.id IN (
	SELECT loading.cargo_id FROM loading
	INNER JOIN ship ON loading.ship_id = ship.id
	WHERE ship.home_port = 'Одесса' 
	AND EXTRACT(ISODOW FROM loading.loading_date) > 1 
	AND loading.quantity > 10
);

SELECT DISTINCT
    ship.name AS ship_name,
    loading_place.port,
    loading_place.name AS place_name
FROM loading
INNER JOIN ship ON loading.ship_id = ship.id
INNER JOIN loading_place ON loading.loading_place_id = loading_place.id
WHERE ship.home_port != loading_place.port
    AND loading_place.id IN (
        SELECT id FROM loading_place
        WHERE fee_percent > 3
    )
ORDER BY loading_place.port;

SELECT DISTINCT
    cargo.name AS cargo_name,
    cargo.price
FROM loading
INNER JOIN cargo ON loading.cargo_id = cargo.id
WHERE loading.ship_id IN (
    SELECT id FROM ship
    WHERE name = 'Генуя'
)
AND loading.loading_place_id IN (
    SELECT id FROM loading_place
    WHERE fee_percent > 2
);

-- Задание 11.

SELECT DISTINCT ship.home_port FROM loading
INNER JOIN ship ON ship.id = loading.ship_id
WHERE EXTRACT(ISODOW FROM loading_date) = 3 
	AND loading.total_cost >= ALL(
		SELECT loading.total_cost FROM loading
		WHERE EXTRACT(ISODOW FROM loading_date) = 3
	);

SELECT cargo.name FROM cargo
WHERE cargo.id = ANY (
	SELECT loading.cargo_id FROM loading
	INNER JOIN ship ON ship.id = loading.ship_id
	WHERE loading.quantity > 20 
	AND ship.home_port = 'Владивосток'
);

WITH suitable_places AS (
    SELECT loading_place.name,
           loading_place.fee_percent
    FROM loading
    INNER JOIN loading_place ON loading_place.id = loading.loading_place_id
    WHERE loading.total_cost > 500000
    GROUP BY loading_place.id
    HAVING COUNT(loading.loading_place_id) >= 2
)
SELECT name
FROM suitable_places
WHERE fee_percent <= ALL (
    SELECT fee_percent
    FROM suitable_places
);

SELECT DISTINCT
    ship.name AS ship_name,
    ship.home_port,
    loading_place.port
FROM loading
INNER JOIN ship ON loading.ship_id = ship.id
INNER JOIN loading_place ON loading.loading_place_id = loading_place.id
WHERE loading.id = ANY (
    SELECT id FROM loading
    WHERE total_cost > 50000
        AND EXTRACT(MONTH FROM loading_date) <= 3
);

-- Задание 12.

SELECT ship.home_port FROM ship
UNION
SELECT cargo.storage_port FROM cargo;

-- Задание 13.

SELECT loading_place.name, loading_place.port
FROM loading_place
WHERE EXISTS (
    SELECT 1
    FROM ship
    WHERE ship.home_port IN ('Одесса', 'Мурманск')
)
AND NOT EXISTS (
    SELECT 1
    FROM ship
    WHERE ship.home_port IN ('Одесса', 'Мурманск')
        AND NOT EXISTS (
            SELECT 1
            FROM loading
            WHERE loading.ship_id = ship.id
                AND loading.loading_place_id = loading_place.id
                AND EXTRACT(ISODOW FROM loading.loading_date) < 5
        )
);

SELECT ship.name FROM ship
WHERE NOT EXISTS (
	SELECT 1
	FROM loading
	WHERE ship.id = loading.ship_id 
	GROUP BY loading.loading_place_id
	HAVING COUNT(*) > 1
);

SELECT cargo.name
FROM cargo
WHERE EXISTS (
    SELECT 1
    FROM ship
    WHERE ship.home_port != cargo.storage_port
)
AND NOT EXISTS (
    SELECT 1
    FROM ship
    WHERE ship.home_port != cargo.storage_port
        AND NOT EXISTS (
            SELECT 1
            FROM loading
            WHERE loading.ship_id = ship.id
                AND loading.cargo_id = cargo.id
        )
);

SELECT cargo.name
FROM cargo
WHERE EXISTS (
    SELECT 1
    FROM loading
    INNER JOIN ship ON ship.id = loading.ship_id
    INNER JOIN loading_place
        ON loading_place.id = loading.loading_place_id
    WHERE loading.cargo_id = cargo.id
        AND ship.home_port = 'Владивосток'
        AND loading_place.port = 'Одесса'
        AND EXTRACT(ISODOW FROM loading.loading_date)
            BETWEEN 2 AND 4
)
AND NOT EXISTS (
    SELECT 1
    FROM loading
    INNER JOIN ship ON ship.id = loading.ship_id
    INNER JOIN loading_place
        ON loading_place.id = loading.loading_place_id
    WHERE loading.cargo_id = cargo.id
        AND ship.home_port = 'Владивосток'
        AND (
            loading_place.port != 'Одесса'
            OR EXTRACT(ISODOW FROM loading.loading_date)
                NOT BETWEEN 2 AND 4
        )
);

-- Задание 14.

SELECT ship.name, ship.discount FROM loading
INNER JOIN ship ON ship.id = loading.ship_id
INNER JOIN loading_place ON loading_place.id = loading.loading_place_id
GROUP BY ship.id
HAVING COUNT(DISTINCT loading_place.port) = (SELECT COUNT(DISTINCT port) FROM loading_place)
	AND ship.discount < (SELECT AVG(discount) FROM ship);

SELECT COUNT(*) FROM loading_place
WHERE loading_place.port = 'Владивосток';

SELECT AVG(loading.total_cost) FROM loading
INNER JOIN loading_place ON loading_place.id = loading.loading_place_id
WHERE loading_place.port = 'Одесса';

SELECT SUM(loading.total_cost) FROM loading
INNER JOIN loading_place ON loading_place.id = loading.loading_place_id
INNER JOIN ship ON ship.id = loading.ship_id 
WHERE ship.home_port != loading_place.port;

-- Задание 15.

SELECT ship.name FROM loading
INNER JOIN ship ON ship.id = loading.ship_id
WHERE EXTRACT(ISODOW FROM loading.loading_date) IN (1, 2)
GROUP BY ship.id 
HAVING MAX(loading.total_cost) <= 100000;

SELECT EXTRACT(ISODOW FROM loading.loading_date) AS day_of_week,
	COUNT(*) FROM loading
INNER JOIN loading_place ON loading_place.id = loading.loading_place_id
WHERE loading_place.port = 'Владивосток'
GROUP BY EXTRACT(ISODOW FROM loading.loading_date)
ORDER BY day_of_week;

SELECT cargo.name AS cargo_name,
       loading_place.name AS place_name,
       COALESCE(SUM(loading.total_cost), 0) AS total_sum
FROM cargo
INNER JOIN loading_place
    ON cargo.storage_port = loading_place.port
LEFT JOIN loading
    ON loading.cargo_id = cargo.id
    AND loading.loading_place_id = loading_place.id
GROUP BY cargo.id, loading_place.id
ORDER BY cargo.name, loading_place.name;

SELECT cargo.name AS cargo_name, COUNT(DISTINCT loading.ship_id) FROM loading
RIGHT JOIN cargo ON cargo.id = loading.cargo_id AND EXTRACT(ISODOW FROM loading.loading_date) > 1
GROUP BY cargo.id;
