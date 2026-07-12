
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
SELECT TOP 10 *
FROM Dim_Customer;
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
FROM supply_chain_table;

INSERT INTO Dim_Date
(
    DateKey,
    FullDate,
    Month,
    Year
)
SELECT DISTINCT
    CONVERT(INT, CONVERT(VARCHAR(8), OrderDate,112)),
    CAST(OrderDate AS DATE),
    MONTH(OrderDate),
    YEAR(OrderDate)
FROM supply_chain_table;

INSERT INTO Dim_Shipping
(
    ShippingMode,
    DeliveryStatus,
    DaysForShippingReal,
    DaysForShipmentScheduled,
    LateDeliveryRisk
)
SELECT DISTINCT
    Shipping_Mode,
    Delivery_Status,
    Days_for_shipping_real,
    Days_for_shipment_scheduled,
    Late_delivery_risk
FROM supply_chain_table;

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
SELECT DISTINCT
    Order_City,
    Order_State,
    Order_Country,
    Order_Region,
    Market,
    Latitude,
    Longitude
FROM supply_chain_table;

