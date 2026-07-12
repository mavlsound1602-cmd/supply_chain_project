SELECT TOP 20
    c.CustomerKey,
    p.ProductKey,
    d.DateKey,
    s.ShippingKey,
    l.LocationKey,

    sc.Order_Id,
    sc.Sales,
    sc.Order_Item_Quantity,
    sc.Order_Item_Total
FROM supply_chain_table sc

INNER JOIN Dim_Customer c
ON sc.Customer_Id=c.CustomerID

INNER JOIN Dim_Product p
ON sc.Product_Card_Id=p.ProductCardID

INNER JOIN Dim_Date d
ON CAST(sc.OrderDate AS DATE)=d.FullDate

INNER JOIN Dim_Shipping s
ON sc.Shipping_Mode=s.ShippingMode

INNER JOIN Dim_Location l
ON sc.Order_City=l.OrderCity
AND sc.Order_State=l.OrderState
AND sc.Order_Country=l.OrderCountry;
INSERT INTO Fact_Sales
(
    CustomerKey,
    ProductKey,
    DateKey,
    ShippingKey,
    LocationKey,
    OrderID,
    Sales,
    OrderItemQuantity,
    OrderItemTotal
)
SELECT
    c.CustomerKey,
    p.ProductKey,
    d.DateKey,
    s.ShippingKey,
    l.LocationKey,
    sc.Order_Id,
    sc.Sales,
    sc.Order_Item_Quantity,
    sc.Order_Item_Total
FROM supply_chain_table sc
INNER JOIN Dim_Customer c
ON sc.Customer_Id=c.CustomerID
INNER JOIN Dim_Product p
ON sc.Product_Card_Id=p.ProductCardID
INNER JOIN Dim_Date d
ON CAST(sc.OrderDate AS DATE)=d.FullDate
INNER JOIN Dim_Shipping s
ON sc.Shipping_Mode=s.ShippingMode
INNER JOIN Dim_Location l
ON sc.Order_City=l.OrderCity
AND sc.Order_State=l.OrderState
AND sc.Order_Country=l.OrderCountry;    

ALTER TABLE Fact_Sales
ADD CONSTRAINT FK_Customer
FOREIGN KEY (CustomerKey)
REFERENCES Dim_Customer(CustomerKey);

ALTER TABLE Fact_Sales
ADD CONSTRAINT FK_Product
FOREIGN KEY (ProductKey)
REFERENCES Dim_Product(ProductKey);

ALTER TABLE Fact_Sales
ADD CONSTRAINT FK_Date
FOREIGN KEY (DateKey)
REFERENCES Dim_Date(DateKey);

ALTER TABLE Fact_Sales
ADD CONSTRAINT FK_Shipping
FOREIGN KEY (ShippingKey)
REFERENCES Dim_Shipping(ShippingKey);

ALTER TABLE Fact_Sales
ADD CONSTRAINT FK_Location
FOREIGN KEY (LocationKey)
REFERENCES Dim_Location(LocationKey);
SELECT COUNT(*) FROM Fact_Sales

SELECT CustomerID, COUNT(*) AS cnt
FROM Dim_Customer
GROUP BY CustomerID
HAVING COUNT(*) > 1;
SELECT ProductCardID, COUNT(*) AS cnt
FROM Dim_Product
GROUP BY ProductCardID
HAVING COUNT(*) > 1;
SELECT ShippingMode, COUNT(*) AS cnt
FROM Dim_Shipping
GROUP BY ShippingMode
HAVING COUNT(*) > 1;

SELECT FullDate, COUNT(*) AS cnt
FROM Dim_Date
GROUP BY FullDate
HAVING COUNT(*) > 1;

SELECT
    OrderCity,
    OrderState,
    OrderCountry,
    COUNT(*) AS cnt
FROM Dim_Location
GROUP BY
    OrderCity,
    OrderState,
    OrderCountry
HAVING COUNT(*) > 1;


SELECT COUNT(*) FROM Dim_Customer;
SELECT COUNT(*) FROM Dim_Product;
SELECT COUNT(*) FROM Dim_Date;
SELECT COUNT(*) FROM Dim_Shipping;
SELECT COUNT(*) FROM Dim_Location;


SELECT
    OrderCity,
    OrderState,
    OrderCountry,
    COUNT(*) AS cnt
FROM Dim_Location
GROUP BY
    OrderCity,
    OrderState,
    OrderCountry
HAVING COUNT(*) > 1
ORDER BY cnt DESC;

SELECT
    ShippingMode,
    COUNT(*) AS cnt
FROM Dim_Shipping
GROUP BY ShippingMode
HAVING COUNT(*) > 1;

INSERT INTO Dim_Location
(
    OrderCity,
    OrderState,
    OrderCountry,
    OrderRegion,
    Market,
    Latitude,
    Longitude
)
SELECT
    Order_City,
    Order_State,
    Order_Country,
    MAX(Order_Region),
    MAX(Market),
    MAX(Latitude),
    MAX(Longitude)
FROM supply_chain_table
GROUP BY
    Order_City,
    Order_State,
    Order_Country;

SELECT TOP 20
    OrderCity,
    OrderState,
    OrderCountry,
    COUNT(*) AS cnt
FROM Dim_Location
GROUP BY
    OrderCity,
    OrderState,
    OrderCountry
HAVING COUNT(*) > 1
ORDER BY cnt DESC;

SELECT COUNT(*) AS LocationRows
FROM Dim_Location;

SELECT COUNT(*)
FROM
(
    SELECT DISTINCT
        OrderCity,
        OrderState,
        OrderCountry
    FROM Dim_Location
) x;

CREATE INDEX IX_DimLocation
ON Dim_Location(OrderCity, OrderState, OrderCountry);

CREATE INDEX IX_SC_Location
ON supply_chain_table(Order_City, Order_State, Order_Country);

TRUNCATE TABLE Dim_Location
SELECT COUNT(*) 
FROM Fact_Sales;
DROP TABLE Fact_Sales;

CREATE TABLE Fact_Sales
(
    SalesKey INT IDENTITY(1,1) PRIMARY KEY,
    CustomerKey INT,
    ProductKey INT,
    DateKey INT,
    ShippingKey INT,
    LocationKey INT,
    OrderID INT,
    Sales DECIMAL(18,2),
    OrderItemQuantity INT,
    OrderItemTotal DECIMAL(18,2)
);
SELECT COUNT(*) FROM supply_chain_table

SELECT
    COUNT(*) AS TotalRows,
    COUNT(DISTINCT OrderCity + '|' + OrderState + '|' + OrderCountry) AS UniqueLocations
FROM Dim_Location;

INSERT INTO Fact_Sales
(
    CustomerKey,
    ProductKey,
    DateKey,
    OrderID,
    Sales,
    OrderItemQuantity,
    OrderItemTotal
)
SELECT
    c.CustomerKey,
    p.ProductKey,
    d.DateKey,
    sc.Order_Id,
    sc.Sales,
    sc.Order_Item_Quantity,
    sc.Order_Item_Total
FROM supply_chain_table sc
INNER JOIN Dim_Customer c
    ON sc.Customer_Id = c.CustomerID
INNER JOIN Dim_Product p
    ON sc.Product_Card_Id = p.ProductCardID
INNER JOIN Dim_Date d
    ON CAST(sc.OrderDate AS DATE) = d.FullDate;

    SELECT COUNT(*) FROM Fact_Sales;

    SELECT
    COUNT(*) AS TotalRows,
    COUNT(DISTINCT OrderCity + '|' + OrderState + '|' + OrderCountry) AS UniqueLocations
FROM Dim_Location;


DROP TABLE Fact_Sales;

DROP TABLE Dim_Location;

CREATE TABLE Dim_Location
(
    LocationKey INT IDENTITY(1,1) PRIMARY KEY,
    OrderCity VARCHAR(100),
    OrderState VARCHAR(100),
    OrderCountry VARCHAR(100),
    OrderRegion VARCHAR(100),
    Market VARCHAR(100)
);


INSERT INTO Dim_Location
(
    OrderCity,
    OrderState,
    OrderCountry,
    OrderRegion,
    Market
)
SELECT DISTINCT
    Order_City,
    Order_State,
    Order_Country,
    Order_Region,
    Market
FROM supply_chain_table;

SELECT COUNT(*) FROM Dim_Location;

CREATE TABLE Fact_Sales
(
    SalesKey INT IDENTITY(1,1) PRIMARY KEY,
    CustomerKey INT,
    ProductKey INT,
    DateKey INT,
    LocationKey INT,
    OrderID INT,
    Sales DECIMAL(18,2),
    OrderItemQuantity INT,
    OrderItemTotal DECIMAL(18,2)
);
CREATE INDEX IX_Customer
ON Dim_Customer(CustomerID);

CREATE INDEX IX_Product
ON Dim_Product(ProductCardID);

CREATE INDEX IX_Date
ON Dim_Date(FullDate);

CREATE INDEX IX_Location
ON Dim_Location(OrderCity, OrderState, OrderCountry);

INSERT INTO Fact_Sales
(
    CustomerKey,
    ProductKey,
    DateKey,
    LocationKey,
    OrderID,
    Sales,
    OrderItemQuantity,
    OrderItemTotal
)
SELECT
    c.CustomerKey,
    p.ProductKey,
    d.DateKey,
    l.LocationKey,
    sc.Order_Id,
    sc.Sales,
    sc.Order_Item_Quantity,
    sc.Order_Item_Total
FROM supply_chain_table sc
INNER JOIN Dim_Customer c
    ON sc.Customer_Id = c.CustomerID
INNER JOIN Dim_Product p
    ON sc.Product_Card_Id = p.ProductCardID
INNER JOIN Dim_Date d
    ON CAST(sc.OrderDate AS DATE) = d.FullDate
INNER JOIN Dim_Location l
    ON sc.Order_City = l.OrderCity
   AND sc.Order_State = l.OrderState
   AND sc.Order_Country = l.OrderCountry;

   SELECT COUNT(*) AS FactRows
FROM Fact_Sales;

SELECT COUNT(*) FROM Fact_Sales;
SELECT SUM(Sales) FROM Fact_Sales;

SELECT COUNT(*) FROM supply_chain_table;
SELECT SUM(Sales) FROM supply_chain_table;

SELECT COUNT(*)
FROM supply_chain_table sc
JOIN Dim_Customer c
ON sc.Customer_Id = c.CustomerID;

SELECT CustomerID, COUNT(*) AS cnt
FROM Dim_Customer
GROUP BY CustomerID
HAVING COUNT(*) > 1;

SELECT TOP 20 *
FROM Dim_Customer
WHERE CustomerID = 4;

SELECT COUNT(*) 
FROM Fact_Sales;

DROP TABLE Fact_Sales;
TRUNCATE TABLE Dim_Customer;

INSERT INTO Dim_Customer
(
    CustomerID,
    CustomerFname,
    CustomerLname,
    CustomerSegment,
    CustomerCity,
    CustomerState,
    CustomerCountry,
    CustomerZipcode,
    House_Number,
    Street_Name
)
SELECT DISTINCT
    Customer_Id,
    Customer_Fname,
    Customer_Lname,
    Customer_Segment,
    Customer_City,
    Customer_State,
    Customer_Country,
    Customer_Zipcode,
    House_Number,
    Street_Name
FROM supply_chain_table;

SELECT COUNT(*) AS TotalRows,
       COUNT(DISTINCT CustomerID) AS UniqueCustomers
FROM Dim_Customer;

SELECT COUNT(*) AS TotalRows,
       COUNT(DISTINCT ProductCardID) AS UniqueProducts
FROM Dim_Product;

TRUNCATE TABLE Dim_Product;

INSERT INTO Dim_Product
(
    ProductCardID,
    ProductName,
    ProductPrice,
    CategoryID,
    CategoryName,
    DepartmentID,
    DepartmentName
)
SELECT DISTINCT
    Product_Card_Id,
    Product_Name,
    Product_Price,
    Category_Id,
    Category_Name,
    Department_Id,
    Department_Name
FROM supply_chain_table


TRUNCATE TABLE Dim_Date;

INSERT INTO Dim_Date
(
    DateKey,
    FullDate,
    Month,
    Year
)
SELECT DISTINCT
    CONVERT(INT,CONVERT(VARCHAR(8),OrderDate,112)),
    CAST(OrderDate AS DATE),
    MONTH(OrderDate),
    YEAR(OrderDate)
FROM supply_chain_table;
DROP TABLE Dim_Location;
CREATE TABLE Dim_Location
(
    LocationKey INT IDENTITY(1,1) PRIMARY KEY,
    OrderCity VARCHAR(100),
    OrderState VARCHAR(100),
    OrderCountry VARCHAR(100),
    OrderRegion VARCHAR(100),
    Market VARCHAR(100)
);

SELECT COUNT(*) FROM Dim_Location;

CREATE TABLE Fact_Sales
(
    SalesKey INT IDENTITY(1,1) PRIMARY KEY,

    CustomerKey INT,
    ProductKey INT,
    DateKey INT,
    LocationKey INT,

    OrderID INT,
    Sales DECIMAL(18,2),
    OrderItemQuantity INT,
    OrderItemTotal DECIMAL(18,2)
);

CREATE INDEX IX_CustomerID
ON Dim_Customer(CustomerID);

INSERT INTO Fact_Sales
(
    CustomerKey,
    ProductKey,
    DateKey,
    LocationKey,
    OrderID,
    Sales,
    OrderItemQuantity,
    OrderItemTotal
)
SELECT
    c.CustomerKey,
    p.ProductKey,
    d.DateKey,
    l.LocationKey,
    sc.Order_Id,
    sc.Sales,
    sc.Order_Item_Quantity,
    sc.Order_Item_Total
FROM supply_chain_table sc
INNER JOIN Dim_Customer c
ON sc.Customer_Id = c.CustomerID
INNER JOIN Dim_Product p
ON sc.Product_Card_Id = p.ProductCardID
INNER JOIN Dim_Date d
ON CAST(sc.OrderDate AS DATE)=d.FullDate
INNER JOIN Dim_Location l
ON sc.Order_City=l.OrderCity
AND sc.Order_State=l.OrderState
AND sc.Order_Country=l.OrderCountry;

SELECT COUNT(*) FROM Fact_Sales;

SELECT
    SUM(Sales) AS FactSales
FROM Fact_Sales;