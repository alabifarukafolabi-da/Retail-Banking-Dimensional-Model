-- PALLADIUM BANK: DIMENSIONAL MODEL (STAR SCHEMA)

-- 1. DIMENSION: DATE
CREATE TABLE Dim_Date (
    DateKey INT PRIMARY KEY, 
    FullDate DATE NOT NULL,
    DayOfWeek VARCHAR(10),
    MonthName VARCHAR(15),
    Quarter INT,
    Year INT
);

-- 2. DIMENSION: BRANCH (SCD Type 1)
CREATE TABLE Dim_Branch (
    BranchKey INT IDENTITY(1,1) PRIMARY KEY, 
    BranchID VARCHAR(50) NOT NULL, 
    BranchName VARCHAR(100),
    City VARCHAR(50), 
    Region VARCHAR(50)
);

-- 3. DIMENSION: PRODUCT 
CREATE TABLE Dim_Product (
    ProductKey INT IDENTITY(1,1) PRIMARY KEY, 
    ProductID VARCHAR(50) NOT NULL, 
    ProductName VARCHAR(100),
    ProductCategory VARCHAR(50), 
    IsActive BIT
);

-- 4. DIMENSION: CUSTOMER (SCD Type 2)
CREATE TABLE Dim_Customer (
    CustomerKey INT IDENTITY(1,1) PRIMARY KEY, 
    CustomerID VARCHAR(50) NOT NULL, 
    CustomerName VARCHAR(100),
    CustomerTier VARCHAR(50), 
    AccountTenureMonths INT,
    ValidFrom DATE NOT NULL,
    ValidTo DATE NULL,
    IsCurrent BIT DEFAULT 1
);

-- 5. FACT: TRANSACTIONS 
CREATE TABLE Fact_Transactions (
    TransactionKey INT IDENTITY(1,1) PRIMARY KEY, 
    DateKey INT FOREIGN KEY REFERENCES Dim_Date(DateKey),
    CustomerKey INT FOREIGN KEY REFERENCES Dim_Customer(CustomerKey),
    BranchKey INT FOREIGN KEY REFERENCES Dim_Branch(BranchKey),
    ProductKey INT FOREIGN KEY REFERENCES Dim_Product(ProductKey),
    TransactionID VARCHAR(100) NOT NULL, 
    Channel VARCHAR(50), 
    TransactionAmount DECIMAL(18,2),
    FeeIncome DECIMAL(18,2)
);

-- 6. AGGREGATION TABLE
CREATE TABLE Fact_Monthly_Branch_Summary (
    SummaryKey INT IDENTITY(1,1) PRIMARY KEY,
    Year INT,
    Month INT,
    BranchKey INT FOREIGN KEY REFERENCES Dim_Branch(BranchKey),
    TotalTransactionVolume INT,
    TotalTransactionValue DECIMAL(18,2),
    TotalFeeIncome DECIMAL(18,2)
);