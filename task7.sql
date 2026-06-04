CREATE TABLE Customers1 (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(50),
    City VARCHAR(50)
);

CREATE TABLE Orders1 (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    Product VARCHAR(50),
    Amount INT,
    FOREIGN KEY (CustomerID) REFERENCES Customers1(CustomerID)
);

INSERT INTO Customers1 VALUES
(1, 'John', 'New York'),
(2, 'Alice', 'Chicago'),
(3, 'Bob', 'Dallas');

INSERT INTO Orders1 VALUES
(101, 1, 'Laptop', 50000),
(102, 2, 'Phone', 20000),
(103, 1, 'Mouse', 1000),
(104, 3, 'Keyboard', 1500);

SELECT * FROM Customers1;

SELECT * FROM Orders1 WHERE Amount > 10000;

SELECT
    Customers1.CustomerName,
    Orders1.Product,
    Orders1.Amount
FROM Customers1 INNER JOIN Orders1 ON Customers1.CustomerID = Orders1.CustomerID;

SELECT
    Customers1.CustomerName,
    Orders1.Product,
    Orders1.Amount
FROM Customers1 LEFT JOIN Orders1 ON Customers1.CustomerID = Orders1.CustomerID;

SELECT
    CustomerID,
    SUM(Amount) AS TotalAmount
FROM Orders1 GROUP BY CustomerID;