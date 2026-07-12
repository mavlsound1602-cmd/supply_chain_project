CREATE DATABASE SCM
use scm;
CREATE TABLE Dim_Customer(
    CustomerKey INT IDENTITY(1,1) PRIMARY KEY,
    CustomerID INT,
    CustomerFname VARCHAR(100),
    CustomerLname VARCHAR(100),
    CustomerSegment VARCHAR(50),
    CustomerCity VARCHAR(100),
    CustomerState VARCHAR(100),
    CustomerCountry VARCHAR(100),
    CustomerZipcode VARCHAR(20),
    House_Number VARCHAR(20),
    Street_Name VARCHAR(255)
);
CREATE TABLE Dim_Product(
    ProductKey INT IDENTITY(1,1) PRIMARY KEY,
    ProductCardID INT,
    ProductName VARCHAR(255),
    ProductPrice DECIMAL(10,2),
    CategoryID INT,
    CategoryName VARCHAR(255),
    DepartmentID INT,
    DepartmentName VARCHAR(255)
);
CREATE TABLE Dim_Date(
    DateKey INT PRIMARY KEY,
    FullDate DATE,
    Month INT,
    Year INT
);
CREATE TABLE Dim_Shipping(
    ShippingKey INT IDENTITY(1,1) PRIMARY KEY,
    ShippingMode VARCHAR(100),
    DeliveryStatus VARCHAR(100),
    DaysForShippingReal INT,
    DaysForShipmentScheduled INT,
    LateDeliveryRisk INT
);

CREATE TABLE Dim_Location(
    LocationKey INT IDENTITY(1,1) PRIMARY KEY,
    OrderCity VARCHAR(100),
    OrderState VARCHAR(100),
    OrderCountry VARCHAR(100),
    OrderRegion VARCHAR(100),
    Market VARCHAR(100),
    Latitude FLOAT,
    Longitude FLOAT
);


CREATE TABLE Fact_Sales(
    SalesKey INT IDENTITY(1,1) PRIMARY KEY,

    CustomerKey INT,
    ProductKey INT,
    DateKey INT,
    ShippingKey INT,
    LocationKey INT,

    OrderID INT,

    Sales DECIMAL(18,2),
    OrderItemQuantity INT,
    OrderItemTotal DECIMAL(18,2),

    BenefitPerOrder DECIMAL(18,2),
    OrderProfitPerOrder DECIMAL(18,2),

    Discount DECIMAL(18,2),
    DiscountRate DECIMAL(10,4),

    FOREIGN KEY (CustomerKey)
    REFERENCES Dim_Customer(CustomerKey),

    FOREIGN KEY (ProductKey)
    REFERENCES Dim_Product(ProductKey),

    FOREIGN KEY (DateKey)
    REFERENCES Dim_Date(DateKey),

    FOREIGN KEY (ShippingKey)
    REFERENCES Dim_Shipping(ShippingKey),

    FOREIGN KEY (LocationKey)
    REFERENCES Dim_Location(LocationKey)
);