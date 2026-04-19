-- 1. Tworzymy tabelę z informacjami o użytkownikach (jeśli nie istnieje)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'Users')
BEGIN
    CREATE TABLE Users (
        UserId INT PRIMARY KEY IDENTITY(1,1),
        FirstName NVARCHAR(50),
        LastName NVARCHAR(50),
        Email NVARCHAR(100) UNIQUE,
        CreatedAt DATETIME DEFAULT GETDATE()
    );
END
GO

-- 2. Tworzymy tabelę do logowania wdrożeń, żebyśmy widzieli, kiedy GitHub tu był
IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'DeploymentLog')
BEGIN
    CREATE TABLE DeploymentLog (
        LogId INT PRIMARY KEY IDENTITY(1,1),
        DeployedAt DATETIME DEFAULT GETDATE(),
        VersionTag NVARCHAR(50),
        Info NVARCHAR(MAX)
    );
END
GO

-- 3. Dodajemy wpis o nowym wdrożeniu
INSERT INTO DeploymentLog (VersionTag, Info)
VALUES ('v1.0', 'Initial deployment via GitHub Actions');
GO