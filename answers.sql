USE salesdb;

-- Q1
SELECT OrderID, CustomerName, 'Laptop'   
AS Product FROM ProductDetail WHERE OrderID = 101
UNION ALL
SELECT OrderID, CustomerName, 'Mouse'    
AS Product FROM ProductDetail WHERE OrderID = 101
UNION ALL
SELECT OrderID, CustomerName, 'Tablet'   
AS Product FROM ProductDetail WHERE OrderID = 102
UNION ALL
SELECT OrderID, CustomerName, 'Keyboard' 
AS Product FROM ProductDetail WHERE OrderID = 102
UNION ALL
SELECT OrderID, CustomerName, 'Mouse'    
AS Product FROM ProductDetail WHERE OrderID = 102
UNION ALL
SELECT OrderID, CustomerName, 'Phone'    
AS Product FROM ProductDetail WHERE OrderID = 103;

-- Q2
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerName VARCHAR(100)
);
INSERT INTO Orders (OrderID, CustomerName)
SELECT DISTINCT OrderID, CustomerName
FROM orderDetails;

CREATE TABLE OrderItems (
    OrderID INT,
    Product VARCHAR(100),
    Quantity INT,
    PRIMARY KEY (OrderID, Product),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID)
);
INSERT INTO OrderItems (OrderID, product, Quantity)
SELECT OrderID, Product, Quantity
FROM OrderDetails;