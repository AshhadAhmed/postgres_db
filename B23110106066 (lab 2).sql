CREATE DATABASE CarShowroomDB;

CREATE TABLE Customers (
    customer_id SERIAL PRIMARY KEY,
    customer_name VARCHAR(255),
    city VARCHAR(255),
    state VARCHAR(255),
    join_date DATE
);

CREATE TABLE Cars (
    car_id SERIAL PRIMARY KEY,
    model VARCHAR(255),
    brand VARCHAR(255),
    year INT,
    price DECIMAL(10, 2),
    color VARCHAR(255),
    inventory_count INT DEFAULT 0
);

CREATE TABLE Salesperson (
    salesperson_id SERIAL PRIMARY KEY,
    name VARCHAR(255),
    department VARCHAR(255),
    hire_date DATE
);

CREATE TABLE Sales (
    sale_id SERIAL PRIMARY KEY,
    customer_id INT,
    car_id INT,
    sale_price DECIMAL(10, 2),
    salesperson_id INT,
    sale_date DATE,
    FOREIGN KEY (car_id) REFERENCES Cars(car_id),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
    FOREIGN KEY (salesperson_id) REFERENCES Salesperson(salesperson_id)
);

CREATE TABLE ServiceRecords (
    record_id SERIAL PRIMARY KEY,
    car_id INT,
    service_date DATE,
    service_type VARCHAR(255),
    cost DECIMAL(10, 2),
    technician_id INT,
    FOREIGN KEY (car_id) REFERENCES Cars(car_id)
);

-- sample data
INSERT INTO Customers (customer_name, city, state, join_date) VALUES
('John Smith', 'New York', 'NY', '2022-01-15'),
('Jane Doe', 'Los Angeles', 'CA', '2022-03-22'),
('Peter Jones', 'Chicago', 'IL', '2023-05-30'),
('Mary Johnson', 'Houston', 'TX', '2023-07-11'),
('David Williams', 'Phoenix', 'AZ', '2024-02-01'),
('Emily Brown', 'Philadelphia', 'PA', '2024-06-19'),
('Michael Davis', 'San Antonio', 'TX', '2024-08-05');

INSERT INTO Cars (model, brand, year, price, color, inventory_count) VALUES
('Model 3', 'Tesla', 2023, 55000.00, 'Red', 5),
('Focus', 'Ford', 2021, 22000.00, 'Silver', 12),
('Civic', 'Honda', 2024, 25000.00, 'Blue', 10),
('F-150', 'Ford', 2022, 65000.00, 'Black', 3),
('Camry', 'Toyota', 2024, 35000.00, 'Silver', 8),
('Edge', 'Ford', 2022, 35000.00, 'Gray', 6),
('Mustang', 'Ford', 2023, 70000.00, 'Red', 4),
('Corvette', 'Chevrolet', 2024, 85000.00, 'Yellow', 2),
('Escape', 'Ford', 2023, 30000.00, 'Blue', 9),
('A4', 'Audi', 2023, 50000.00, 'White', 6);

INSERT INTO Salesperson (name, department, hire_date) VALUES
('Alice Cooper', 'New Cars', '2021-11-01'),
('Bob Vance', 'Used Cars', '2022-08-15'),
('Charlie Day', 'New Cars', '2023-01-20');

INSERT INTO Sales (customer_id, car_id, sale_price, salesperson_id, sale_date) VALUES
(1, 2, 24500.00, 1, '2022-04-01'),
(1, 6, 84500.00, 1, '2024-03-10'),
(4, 7, 49500.00, 3, '2025-07-03'),
(2, 1, 54000.00, 1, '2022-04-05'),
(3, 5, 44000.00, 2, '2025-07-02'),
(3, 4, 34800.00, 3, '2023-06-15'),
(5, 7, 49500.00, 3, '2024-04-12'),
(4, 5, 44000.00, 2, '2023-08-20'),
(5, 6, 84500.00, 1, '2025-07-04');

INSERT INTO ServiceRecords (car_id, service_date, service_type, cost, technician_id) VALUES
(1, '2023-04-10', 'Tire Rotation', 150.00, 101),
(2, '2023-05-12', 'Oil Change', 80.00, 102),
(4, '2024-01-20', 'Brake Inspection', 200.00, 101),
(3, '2025-08-01', 'Engine Overhaul', 1500.00, 103),
(5, '2024-06-01', 'Annual Maintenance', 450.00, 103),
(2, '2024-07-15', 'Air Filter Replacement', 60.00, 102);

-- part 1: aggregate functions
SELECT COUNT(*) FROM Customers;
SELECT AVG(sale_price) FROM Sales;
SELECT MAX(sale_price) FROM Sales;
SELECT SUM(inventory_count) FROM Cars;
SELECT MIN(sale_date), MAX(sale_date) FROM Sales;

-- part 2: GROUP BY clause
SELECT brand, COUNT(model) FROM Cars GROUP BY Cars.brand;
SELECT salesperson_id, SUM(sale_price) FROM Sales GROUP BY Sales.salesperson_id;
SELECT c.model, AVG(s.sale_price) FROM Sales s, Cars c WHERE s.car_id = c.car_id GROUP BY c.model;
SELECT service_type, AVG(cost) FROM ServiceRecords GROUP BY ServiceRecords.service_type;
SELECT brand, color, COUNT(*) FROM Cars GROUP BY brand, color;

-- part 3: HAVING clause
SELECT brand FROM Cars GROUP BY brand HAVING COUNT(model) > 5;
SELECT c.model, COUNT(s.sale_id) FROM Sales s, Cars c WHERE s.car_id = c.car_id GROUP BY c.model HAVING COUNT(s.sale_id) > 10;
SELECT salesperson_id FROM Sales GROUP BY salesperson_id HAVING AVG(sale_price) > 50000;
SELECT TO_CHAR(sale_date, 'YYYY-MM'), COUNT(*) FROM Sales GROUP BY TO_CHAR(sale_date, 'YYYY-MM') HAVING COUNT(*) > 20;
SELECT service_type FROM ServiceRecords GROUP BY service_type HAVING AVG(cost) > 500;