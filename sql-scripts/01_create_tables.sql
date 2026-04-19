-- 1. Tabela Users
IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'Users')
BEGIN
    CREATE TABLE dbo.Users (
        UserId INT PRIMARY KEY IDENTITY(1,1),
        FirstName NVARCHAR(50),
        LastName NVARCHAR(50),
        Email NVARCHAR(100) UNIQUE,
        CreatedAt DATETIME DEFAULT GETDATE()
    );
END
GO

-- 2. Tabela DeploymentLog
IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'DeploymentLog')
BEGIN
    CREATE TABLE dbo.DeploymentLog (
        LogId INT PRIMARY KEY IDENTITY(1,1),
        DeployedAt DATETIME DEFAULT GETDATE(),
        VersionTag NVARCHAR(50),
        Info NVARCHAR(MAX)
    );
END
GO

-- Logujemy wdrożenie tylko raz dla danej wersji (opcjonalnie)
INSERT INTO dbo.DeploymentLog (VersionTag, Info)
VALUES ('v1.0', 'Deployment at ' + CAST(GETDATE() as NVARCHAR(50)));
GO

-- 3. Tabela Products
IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'Products')
BEGIN
    CREATE TABLE dbo.Products (
        ProductID INT PRIMARY KEY IDENTITY(1,1),
        ProductName NVARCHAR(100) NOT NULL,
        Category NVARCHAR(50),
        Price DECIMAL(18,2),
        ValidFrom DATETIME DEFAULT GETDATE()
    );
END
GO

-- 4. Tabela Customers
IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'Customers')
BEGIN
    CREATE TABLE dbo.Customers (
        CustomerID INT PRIMARY KEY IDENTITY(1,1),
        FirstName NVARCHAR(50),
        LastName NVARCHAR(50),
        Email NVARCHAR(100) UNIQUE
    );
END
GO

-- 5. Tabela Sales
IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'Sales')
BEGIN
    CREATE TABLE dbo.Sales (
        SaleID INT PRIMARY KEY IDENTITY(1,1),
        ProductID INT FOREIGN KEY REFERENCES dbo.Products(ProductID),
        CustomerID INT FOREIGN KEY REFERENCES dbo.Customers(CustomerID),
        Quantity INT,
        SaleDate DATETIME DEFAULT GETDATE()
    );
END
GO

-- 6. Dane początkowe (zabezpieczone przed duplikacją)
IF NOT EXISTS (SELECT * FROM dbo.Products WHERE ProductName = 'Bicycle')
BEGIN
    INSERT INTO dbo.Products (ProductName, Category, Price) 
    VALUES ('Bicycle', 'Transport', 1200.00), ('Helmet', 'Safety', 150.00);
END

IF NOT EXISTS (SELECT * FROM dbo.Customers WHERE Email = 'jan.k@example.com')
BEGIN
    INSERT INTO dbo.Customers (FirstName, LastName, Email) 
    VALUES ('Jan', 'Kowalski', 'jan.k@example.com'), ('Marcisz', 'Durek', 'mar.dur@gmail.com');
END
GO