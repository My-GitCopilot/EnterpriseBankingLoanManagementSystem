/******************************************************************************
Project      : Enterprise Banking Loan Management System
Module       : Master
Script No.   : 004
Script Name  : CreateMasterCurrency.sql
Author       : Ranjeet Batham
Description  : Creates the Master.Currency table.
******************************************************************************/

------------------------------------------------------------
-- Create Table
------------------------------------------------------------
IF OBJECT_ID(N'Master.Currency', N'U') IS NULL
BEGIN
    CREATE TABLE Master.Currency
    (
        ----------------------------------------------------------------------
        -- Primary Key
        ----------------------------------------------------------------------
        CurrencyId INT IDENTITY(1,1) NOT NULL,

        ----------------------------------------------------------------------
        -- Business Information
        ----------------------------------------------------------------------
        CurrencyCode CHAR(3) NOT NULL,

        NumericCode CHAR(3) NULL,

        CurrencyName NVARCHAR(50) NOT NULL,

        Symbol NVARCHAR(10) NULL,

        DecimalPlaces TINYINT NOT NULL
            CONSTRAINT DF_Master_Currency_DecimalPlaces
            DEFAULT (2),

        ----------------------------------------------------------------------
        -- Status
        ----------------------------------------------------------------------
        IsActive BIT NOT NULL
            CONSTRAINT DF_Master_Currency_IsActive
            DEFAULT (1),

        ----------------------------------------------------------------------
        -- Audit
        ----------------------------------------------------------------------
        CreatedOn DATETIME2(7) NOT NULL
            CONSTRAINT DF_Master_Currency_CreatedOn
            DEFAULT (SYSUTCDATETIME()),

        CreatedBy BIGINT NULL,

        ModifiedOn DATETIME2(7) NULL,

        ModifiedBy BIGINT NULL,

        ----------------------------------------------------------------------
        -- Concurrency
        ----------------------------------------------------------------------
        RowVersion ROWVERSION NOT NULL,

        ----------------------------------------------------------------------
        -- Constraints
        ----------------------------------------------------------------------
        CONSTRAINT PK_Master_Currency
            PRIMARY KEY CLUSTERED (CurrencyId),

        CONSTRAINT UQ_Master_Currency_Code
            UNIQUE (CurrencyCode),

        CONSTRAINT UQ_Master_Currency_Name
            UNIQUE (CurrencyName),

        CONSTRAINT UQ_Master_Currency_NumericCode
            UNIQUE (NumericCode),

        CONSTRAINT CK_Master_Currency_Code
            CHECK (LEN(TRIM(CurrencyCode)) = 3),

        CONSTRAINT CK_Master_Currency_Name
            CHECK (LEN(TRIM(CurrencyName)) > 0),

        CONSTRAINT CK_Master_Currency_DecimalPlaces
            CHECK (DecimalPlaces BETWEEN 0 AND 4)
    );
END;
GO