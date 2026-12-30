CREATE DATABASE procurement_analytics;
USE procurement_analytics;
SHOW DATABASES;
CREATE TABLE suppliers (
    supplier_id INT PRIMARY KEY,
    supplier_name VARCHAR(100),
    city VARCHAR(50),
    contact_person VARCHAR(100),
    payment_terms VARCHAR(50)
);
SHOW TABLES;
DESCRIBE suppliers;
INSERT INTO suppliers
(supplier_id, supplier_name, city, contact_person, payment_terms)
VALUES
(101, 'Alpha Industrial Supplies', 'Jaipur', 'Rajesh Sharma', 'Net 30'),
(102, 'Bharat Components', 'Delhi', 'Amit Verma', 'Net 45'),
(103, 'Classic Metals', 'Mumbai', 'Suresh Patel', 'Net 30'),
(104, 'Dynamic Electronics', 'Pune', 'Neha Gupta', 'Net 60'),
(105, 'Evergreen Plastics', 'Ahmedabad', 'Rohit Mehta', 'Net 30'),
(106, 'Future Engineering', 'Bengaluru', 'Priya Nair', 'Net 45'),
(107, 'Global Packaging', 'Hyderabad', 'Karan Singh', 'Net 30'),
(108, 'Horizon Industrial', 'Chennai', 'Vikram Rao', 'Net 60');
SELECT * FROM suppliers;
SELECT supplier_name, city
FROM suppliers;
CREATE TABLE purchase_orders (
    purchase_order_id INT PRIMARY KEY,
    supplier_id INT NOT NULL,
    product_name VARCHAR(100),
    quantity INT,
    unit_price DECIMAL(10,2),
    order_date DATE,
    expected_delivery_date DATE,
    actual_delivery_date DATE,

    FOREIGN KEY (supplier_id)
    REFERENCES suppliers(supplier_id)
);
SHOW TABLES;
DESCRIBE purchase_orders;
INSERT INTO purchase_orders
(purchase_order_id, supplier_id, product_name, quantity,
 unit_price, order_date, expected_delivery_date, actual_delivery_date)
VALUES
(1001,101,'Steel Bolt',5000,12.00,'2025-01-02','2025-01-12','2025-01-11'),
(1002,102,'Copper Wire',1200,85.00,'2025-01-04','2025-01-14','2025-01-18'),
(1003,103,'Aluminium Sheet',800,150.00,'2025-01-06','2025-01-20','2025-01-20'),
(1004,104,'Electric Motor',100,2500.00,'2025-01-08','2025-01-25','2025-01-28'),
(1005,105,'Plastic Casing',2000,45.00,'2025-01-10','2025-01-18','2025-01-17'),
(1006,106,'Bearing Unit',500,320.00,'2025-01-12','2025-01-22','2025-01-26'),
(1007,107,'Packaging Box',4000,22.00,'2025-01-14','2025-01-20','2025-01-20'),
(1008,108,'Power Cable',600,140.00,'2025-01-16','2025-01-28','2025-01-30'),
(1009,101,'Steel Pipe',900,95.00,'2025-01-18','2025-01-29','2025-01-27'),
(1010,102,'Control Panel',80,1800.00,'2025-01-20','2025-02-02','2025-02-05'),
(1011,103,'Rubber Gasket',3000,18.00,'2025-01-22','2025-02-01','2025-02-01'),
(1012,104,'Sensor Module',150,950.00,'2025-01-24','2025-02-05','2025-02-10'),
(1013,105,'LED Indicator',1000,65.00,'2025-01-26','2025-02-04','2025-02-03'),
(1014,106,'Fan Assembly',250,750.00,'2025-01-28','2025-02-10','2025-02-14'),
(1015,107,'Carton Label',6000,5.00,'2025-01-30','2025-02-05','2025-02-05'),
(1016,108,'Valve Assembly',200,680.00,'2025-02-01','2025-02-14','2025-02-16'),
(1017,101,'Screw Set',7000,8.00,'2025-02-03','2025-02-12','2025-02-12'),
(1018,102,'Metal Frame',300,420.00,'2025-02-05','2025-02-18','2025-02-22'),
(1019,103,'Cooling Fan',400,550.00,'2025-02-07','2025-02-17','2025-02-16'),
(1020,104,'Steel Bolt',4500,12.00,'2025-02-09','2025-02-19','2025-02-23'),
(1021,105,'Copper Wire',900,85.00,'2025-02-11','2025-02-24','2025-02-24'),
(1022,106,'Plastic Casing',1800,45.00,'2025-02-13','2025-02-22','2025-02-25'),
(1023,107,'Electric Motor',60,2500.00,'2025-02-15','2025-02-28','2025-02-27'),
(1024,108,'Bearing Unit',350,320.00,'2025-02-17','2025-03-01','2025-03-05'),
(1025,101,'Packaging Box',5000,22.00,'2025-02-19','2025-02-27','2025-02-27'),
(1026,102,'Power Cable',750,140.00,'2025-02-21','2025-03-05','2025-03-08'),
(1027,103,'Control Panel',100,1800.00,'2025-02-23','2025-03-08','2025-03-07'),
(1028,104,'Aluminium Sheet',600,150.00,'2025-02-25','2025-03-10','2025-03-14'),
(1029,105,'Steel Pipe',700,95.00,'2025-02-27','2025-03-08','2025-03-08'),
(1030,106,'Rubber Gasket',2500,18.00,'2025-03-01','2025-03-12','2025-03-15');
SELECT * FROM purchase_orders;
SELECT COUNT(*) AS total_purchase_orders
FROM purchase_orders;
SELECT
    purchase_order_id,
    product_name,
    quantity,
    unit_price,
    quantity * unit_price AS total_order_value
FROM purchase_orders;
SELECT
    s.supplier_name,
    SUM(p.quantity * p.unit_price) AS total_purchase_value
FROM suppliers s
JOIN purchase_orders p
    ON s.supplier_id = p.supplier_id
GROUP BY s.supplier_name
ORDER BY total_purchase_value DESC;
SELECT
    purchase_order_id,
    supplier_id,
    product_name,
    expected_delivery_date,
    actual_delivery_date
FROM purchase_orders
WHERE actual_delivery_date > expected_delivery_date;
SELECT
    s.supplier_name,
    COUNT(p.purchase_order_id) AS total_orders,

    SUM(
        CASE
            WHEN p.actual_delivery_date <= p.expected_delivery_date
            THEN 1
            ELSE 0
        END
    ) AS on_time_orders,

    ROUND(
        100.0 * SUM(
            CASE
                WHEN p.actual_delivery_date <= p.expected_delivery_date
                THEN 1
                ELSE 0
            END
        ) / COUNT(p.purchase_order_id),
        2
    ) AS on_time_delivery_percentage

FROM suppliers s

JOIN purchase_orders p
    ON s.supplier_id = p.supplier_id

GROUP BY s.supplier_name

ORDER BY on_time_delivery_percentage DESC;
SELECT
    purchase_order_id,
    supplier_id,
    product_name,
    expected_delivery_date,
    actual_delivery_date,
    DATEDIFF(
        actual_delivery_date,
        expected_delivery_date
    ) AS delay_days
FROM purchase_orders
ORDER BY delay_days DESC;
SELECT
    s.supplier_name,
    COUNT(p.purchase_order_id) AS total_orders,

    SUM(
        CASE
            WHEN p.actual_delivery_date > p.expected_delivery_date
            THEN 1 ELSE 0
        END
    ) AS delayed_orders,

    ROUND(
        AVG(
            GREATEST(
                DATEDIFF(
                    p.actual_delivery_date,
                    p.expected_delivery_date
                ),
                0
            )
        ), 2
    ) AS average_delay_days

FROM suppliers s

JOIN purchase_orders p
    ON s.supplier_id = p.supplier_id

GROUP BY s.supplier_name
ORDER BY average_delay_days DESC;
SELECT
    s.supplier_name,

    ROUND(
        100.0 * SUM(
            CASE
                WHEN p.actual_delivery_date <= p.expected_delivery_date
                THEN 1 ELSE 0
            END
        ) / COUNT(*), 2
    ) AS on_time_delivery_percentage,

    CASE
        WHEN
            100.0 * SUM(
                CASE
                    WHEN p.actual_delivery_date <= p.expected_delivery_date
                    THEN 1 ELSE 0
                END
            ) / COUNT(*) >= 80
        THEN 'Good Performance'

        WHEN
            100.0 * SUM(
                CASE
                    WHEN p.actual_delivery_date <= p.expected_delivery_date
                    THEN 1 ELSE 0
                END
            ) / COUNT(*) >= 50
        THEN 'Average Performance'

        ELSE 'Poor Performance'
    END AS supplier_rating

FROM suppliers s

JOIN purchase_orders p
    ON s.supplier_id = p.supplier_id

GROUP BY s.supplier_name
ORDER BY on_time_delivery_percentage DESC;
SELECT
    s.supplier_id,
    s.supplier_name,

    COUNT(p.purchase_order_id) AS total_orders,

    SUM(p.quantity * p.unit_price) AS total_purchase_value,

    SUM(
        CASE
            WHEN p.actual_delivery_date > p.expected_delivery_date
            THEN 1 ELSE 0
        END
    ) AS delayed_orders,

    SUM(
        CASE
            WHEN p.actual_delivery_date <= p.expected_delivery_date
            THEN 1 ELSE 0
        END
    ) AS on_time_orders,

    ROUND(
        100.0 * SUM(
            CASE
                WHEN p.actual_delivery_date <= p.expected_delivery_date
                THEN 1 ELSE 0
            END
        ) / COUNT(*), 2
    ) AS on_time_delivery_percentage,

    ROUND(
        AVG(
            GREATEST(
                DATEDIFF(
                    p.actual_delivery_date,
                    p.expected_delivery_date
                ), 0
            )
        ), 2
    ) AS average_delay_days

FROM suppliers s

JOIN purchase_orders p
    ON s.supplier_id = p.supplier_id

GROUP BY
    s.supplier_id,
    s.supplier_name

ORDER BY total_purchase_value DESC;
SELECT
    product_name,
    SUM(quantity) AS total_quantity_ordered,
    SUM(quantity * unit_price) AS total_procurement_value,
    COUNT(purchase_order_id) AS number_of_orders
FROM purchase_orders
GROUP BY product_name
ORDER BY total_procurement_value DESC;
SELECT
    purchase_order_id,
    product_name,
    supplier_id,
    DATEDIFF(
        actual_delivery_date,
        expected_delivery_date
    ) AS delay_days
FROM purchase_orders
WHERE actual_delivery_date > expected_delivery_date
ORDER BY delay_days DESC;
SELECT
    p.purchase_order_id,
    s.supplier_name,
    p.product_name,
    p.expected_delivery_date,
    p.actual_delivery_date,
    DATEDIFF(
        p.actual_delivery_date,
        p.expected_delivery_date
    ) AS delay_days
FROM purchase_orders p
JOIN suppliers s
    ON p.supplier_id = s.supplier_id
WHERE p.actual_delivery_date > p.expected_delivery_date
ORDER BY delay_days DESC;
SELECT
    COUNT(*) AS total_orders,

    SUM(quantity * unit_price) AS total_procurement_spend,

    SUM(
        CASE
            WHEN actual_delivery_date > expected_delivery_date
            THEN 1 ELSE 0
        END
    ) AS delayed_orders,

    ROUND(
        100.0 * SUM(
            CASE
                WHEN actual_delivery_date <= expected_delivery_date
                THEN 1 ELSE 0
            END
        ) / COUNT(*), 2
    ) AS overall_on_time_delivery_percentage

FROM purchase_orders;
