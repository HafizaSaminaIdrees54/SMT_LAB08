IF DB_ID(N'BMS_DB') IS NULL
BEGIN
    CREATE DATABASE BMS_DB;
END;
GO

USE BMS_DB;
GO

IF OBJECT_ID(N'dbo.products', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.products
    (
        Id          INT IDENTITY(1, 1) NOT NULL PRIMARY KEY,
        Title       VARCHAR(50) NOT NULL,
        [description] VARCHAR(50) NOT NULL,
        [image]     VARCHAR(255) NOT NULL,
        price       INT NOT NULL,
        quantity    INT NOT NULL,
        [status]    VARCHAR(1) NOT NULL
    );
END;
GO
