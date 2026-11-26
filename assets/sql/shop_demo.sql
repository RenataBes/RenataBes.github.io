-- Run in a new empty PostgreSQL database.
BEGIN;
CREATE TABLE customers (customer_id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY, name text NOT NULL, city text);
CREATE TABLE orders (order_id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY, customer_id integer NOT NULL REFERENCES customers(customer_id), order_date date NOT NULL, amount numeric(10,2) CHECK (amount >= 0));
INSERT INTO customers(name,city) VALUES ('Анна','Краснодар'),('Иван','Москва'),('Мария',NULL);
INSERT INTO orders(customer_id,order_date,amount) VALUES (1,'2026-01-10',1200),(1,'2026-01-11',850),(2,'2026-01-11',2100),(2,'2026-01-12',300);
COMMIT;
