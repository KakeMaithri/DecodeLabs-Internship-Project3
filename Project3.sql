CREATE DATABASE project3;
USE project3;
CREATE TABLE sales (
    OrderID VARCHAR(20),
    Date DATE,
    CustomerID VARCHAR(20),
    Product VARCHAR(100),
    Quantity INT,
    UnitPrice DECIMAL(10,2),
    ShippingAddress VARCHAR(255),
    PaymentMethod VARCHAR(50),
    OrderStatus VARCHAR(50),
    TrackingNumber VARCHAR(50),
    ItemsInCart INT,
    CouponCode VARCHAR(50),
    ReferralSource VARCHAR(50),
    TotalPrice DECIMAL(10,2)
);
SELECT COUNT(*) AS TotalOrders
FROM sales;
SELECT Product,
SUM(TotalPrice) AS Revenue
FROM sales
GROUP BY Product
ORDER BY Revenue DESC;
SELECT Product,
SUM(Quantity) AS QuantitySold
FROM sales
GROUP BY Product
ORDER BY QuantitySold DESC;
SELECT PaymentMethod,
COUNT(*) AS Orders
FROM sales
GROUP BY PaymentMethod
ORDER BY Orders DESC;
SELECT PaymentMethod,
AVG(TotalPrice) AS AvgOrderValue
FROM sales
GROUP BY PaymentMethod;
SELECT OrderStatus,
COUNT(*) AS Orders
FROM sales
GROUP BY OrderStatus;
SELECT CouponCode,
COUNT(*) AS UsageCount
FROM sales
GROUP BY CouponCode
ORDER BY UsageCount DESC;
SELECT ReferralSource,
COUNT(*) AS Orders
FROM sales
GROUP BY ReferralSource
ORDER BY Orders DESC;