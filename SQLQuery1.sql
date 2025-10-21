CREATE DATABASE Market;
USE Market;
CREATE TABLE Products (
    Id INT PRIMARY KEY IDENTITY(1,1),
    Name NVARCHAR(100),
    Price DECIMAL(10,2)
);
ALTER TABLE Products
ADD Brand NVARCHAR(100);
INSERT INTO Products (Name, Price, Brand)
VALUES
('iPhone 15', 2200, 'Apple'),
('Galaxy S24', 1800, 'Samsung'),
('Redmi Note 13', 700, 'Xiaomi'),
('MacBook Air', 2600, 'Apple'),
('ThinkPad X1', 2300, 'Lenovo'),
('ROG Laptop', 3500, 'Asus'),
('AirPods Pro', 550, 'Apple'),
('Galaxy Buds 2', 400, 'Samsung'),
('Smart TV', 1200, 'LG'),
('Washing Machine', 900, 'Bosch'),
('Refrigerator', 1500, 'Siemens'),
('Monitor 27"', 800, 'Acer'),
('Keyboard', 100, 'Logitech'),
('Mouse', 70, 'Logitech'),
('Tablet', 950, 'Huawei');
UPDATE Products
SET Price = 2400
WHERE Name = 'ThinkPad X1';

UPDATE Products
SET Brand = 'Samsung Electronics'
WHERE Brand = 'Samsung';
DELETE FROM Products
WHERE Name = 'Mouse';

DELETE FROM Products
WHERE Price < 100;

SELECT *
FROM Products
WHERE Price < (SELECT AVG(Price) FROM Products);

SELECT *
FROM Products
WHERE Price > 10;

CREATE TABLE Employees (
    Id INT IDENTITY(1,1) PRIMARY KEY,  
    Fullname NVARCHAR(255) NOT NULL,   
    Age INT CHECK (Age >= 0) NOT NULL, 
    Email NVARCHAR(255) NOT NULL UNIQUE, 
    Salary DECIMAL(10,2) NOT NULL CHECK (Salary BETWEEN 300 AND 2000) 
);

INSERT INTO Employees (Fullname, Age, Email, Salary)
VALUES
('Teymur Abbasov', 25, 'teymur@example.com', 1200.50),
('Aysel Huseynova', 30, 'aysel@example.com', 1800.75),
('Murad Quliyev', 22, 'murad@example.com', 950.20),
('Lale Mehdiyeva', 28, 'lale@example.com', 1450.00);
SELECT * FROM Employees;

SELECT * FROM Employees WHERE Salary > 1000;

SELECT Fullname, Salary FROM Employees WHERE Age < 25;

UPDATE Employees
SET Salary = 1000.00
WHERE Fullname = 'Murad Quliyev';

UPDATE Employees
SET Email = 'aysel.huseynova@example.com'
WHERE Id = 2;
DELETE FROM Employees
WHERE Age < 23;


DELETE FROM Employees
WHERE Email = 'murad@example.com';

SELECT TOP 1 * FROM Employees ORDER BY Salary DESC;

SELECT AVG(Salary) AS AverageSalary FROM Employees;


SELECT * FROM Employees
WHERE Salary < (SELECT AVG(Salary) FROM Employees);
