-- Transforming ProductDetail table into 1NF
-- Each product should have its own row
SELECT 
    OrderID,
    CustomerName,
    TRIM(value) AS Product
FROM 
    ProductDetail,
    STRING_SPLIT(Products, ',');

-- Orders table: removes partial dependency
SELECT DISTINCT 
    OrderID,
    CustomerName
FROM 
    OrderDetails;

-- OrderItems table: each row fully depends on the composite key (OrderID, Product)
SELECT 
    OrderID,
    Product,
    Quantity
FROM 
    OrderDetails;

