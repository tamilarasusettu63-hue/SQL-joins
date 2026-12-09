DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customers;

CREATE TABLE customers (
  customer_id INTEGER PRIMARY KEY,
  name TEXT NOT NULL,
  city TEXT NOT NULL
);

CREATE TABLE orders (
  order_id INTEGER PRIMARY KEY,
  customer_id INTEGER NOT NULL REFERENCES customers(customer_id),
  order_date TEXT NOT NULL,
  amount REAL NOT NULL
);

INSERT INTO customers VALUES
 (1,'Asha','Chennai'),(2,'Ravi','Bengaluru'),(3,'Meena','Chennai'),
 (4,'John','Mumbai'),(5,'Priya','Bengaluru'),(6,'Kumar','Delhi');

INSERT INTO orders VALUES
 (101,1,'2026-01-05',1200),(102,1,'2026-02-11',800),(103,2,'2026-01-20',450),
 (104,3,'2026-02-02',2300),(105,3,'2026-03-14',150),(106,4,'2026-03-01',990),
 (107,5,'2026-03-09',3100),(108,2,'2026-03-22',620),(109,1,'2026-03-30',540);
