-- Assignment: Database Design and Normalization
-- Student Answers


-- Question 1: Achieving 1NF

-- Create ProductDetail_1NF table
CREATE TABLE ProductDetail_1NF (
    OrderID INT,
    CustomerName VARCHAR(100),
    Product VARCHAR(50)
);

-- Insert data into ProductDetail_1NF
INSERT INTO ProductDetail_1NF (OrderID, CustomerName, Product)
VALUES
(101, 'John Doe', 'Laptop'),
(101, 'John Doe', 'Mouse'),
(102, 'Jane Smith', 'Tablet'),
(102, 'Jane Smith', 'Keyboard'),
(102, 'Jane Smith', 'Mouse'),
(103, 'Emily Clark', 'Phone');

-- Check results
SELECT * FROM ProductDetail_1NF;

-- Question 2: Achieving 2NF

-- Create Orders table
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerName VARCHAR(100)
);

-- Create OrderItems table
CREATE TABLE OrderItems (
    OrderItemID INT AUTO_INCREMENT PRIMARY KEY,
    OrderID INT,
    Product VARCHAR(50),
    Quantity INT,
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID)
);

-- Insert into Orders
INSERT INTO Orders (OrderID, CustomerName)
VALUES
(101, 'John Doe'),
(102, 'Jane Smith'),
(103, 'Emily Clark');

-- Insert into OrderItems
INSERT INTO OrderItems (OrderID, Product, Quantity)
VALUES
(101, 'Laptop', 2),
(101, 'Mouse', 1),
(102, 'Tablet', 3),
(102, 'Keyboard', 1),
(102, 'Mouse', 2),
(103, 'Phone', 1);

-- Check results
SELECT * FROM Orders;
SELECT * FROM OrderItems;

-- Question 3: Achieving 3NF

-- Create Customers table
CREATE TABLE Customers (
    CustomerID INT AUTO_INCREMENT PRIMARY KEY,
    CustomerName VARCHAR(100),
    CustomerAddress VARCHAR(255)
);

-- Create Products table
CREATE TABLE Products (
    ProductID INT AUTO_INCREMENT PRIMARY KEY,
    ProductName VARCHAR(100),
    ProductPrice DECIMAL(10,2)
);

-- Create Orders_3NF table
CREATE TABLE Orders_3NF (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

-- Create OrderItems_3NF table
CREATE TABLE OrderItems_3NF (
    OrderItemID INT AUTO_INCREMENT PRIMARY KEY,
    OrderID INT,
    ProductID INT,
    Quantity INT,
    FOREIGN KEY (OrderID) REFERENCES Orders_3NF(OrderID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

-- Insert into Customers
INSERT INTO Customers (CustomerName, CustomerAddress)
VALUES
('John Doe', 'Accra, Ghana'),
('Jane Smith', 'Kumasi, Ghana'),
('Emily Clark', 'Takoradi, Ghana');

-- Insert into Products
INSERT INTO Products (ProductName, ProductPrice)
VALUES
('Laptop', 3000.00),
('Mouse', 50.00),
('Tablet', 1200.00),
('Keyboard', 200.00),
('Phone', 1500.00);

-- Insert into Orders_3NF
INSERT INTO Orders_3NF (OrderID, CustomerID, OrderDate)
VALUES
(101, 1, '2025-09-01'),
(102, 2, '2025-09-02'),
(103, 3, '2025-09-03');

-- Insert into OrderItems_3NF
INSERT INTO OrderItems_3NF (OrderID, ProductID, Quantity)
VALUES
(101, 1, 2),
(101, 2, 1),
(102, 3, 3),
(102, 4, 1),
(102, 2, 2),
(103, 5, 1);

-- Check results
SELECT * FROM Customers;
SELECT * FROM Products;
SELECT * FROM Orders_3NF;
SELECT * FROM OrderItems_3NF;
