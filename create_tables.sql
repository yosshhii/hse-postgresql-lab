CREATE TABLE ship (
	id INTEGER PRIMARY KEY,
	name VARCHAR(32) NOT NULL,
	home_port VARCHAR(32) NOT NULL,
	discount SMALLINT NOT NULL CHECK (discount BETWEEN 0 AND 100) 
);

CREATE TABLE loading_place (
	id INTEGER PRIMARY KEY,
	name VARCHAR(32) NOT NULL,
	port VARCHAR(32) NOT NULL,
	fee_percent SMALLINT NOT NULL CHECK (fee_percent BETWEEN 0 AND 100)
);

CREATE TABLE cargo (
	id INTEGER PRIMARY KEY,
	name VARCHAR(32) NOT NULL,
	storage_port VARCHAR(32) NOT NULL,
	price NUMERIC(10,2) NOT NULL CHECK (price > 0),
	max_quantity INTEGER NOT NULL CHECK (max_quantity > 0)
);

CREATE TABLE loading (
	id INTEGER PRIMARY KEY, 
	loading_date DATE NOT NULL,
	ship_id INTEGER NOT NULL REFERENCES ship(id),
	loading_place_id INTEGER NOT NULL REFERENCES loading_place(id),
	cargo_id INTEGER NOT NULL REFERENCES cargo(id),
	quantity INTEGER NOT NULL CHECK (quantity > 0),
	total_cost NUMERIC(10, 2) NOT NULL CHECK (total_cost >= 0)
);
