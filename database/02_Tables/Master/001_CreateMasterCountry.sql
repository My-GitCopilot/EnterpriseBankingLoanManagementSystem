/******************************************************************************
Project      : Enterprise Banking Loan Management System
Module       : Master
Script No.   : 001
Script Name  : CreateMasterCountry.sql
Author       : Ranjeet Batham
Description  : Creates the Master.Country table.
******************************************************************************/

------------------------------------------------------------
-- Create Table
------------------------------------------------------------
IF OBJECT_ID(N'Master.Country', N'U') IS NULL
BEGIN
    CREATE TABLE Master.Country
    (
        ----------------------------------------------------------------------
        -- Primary Key
        ----------------------------------------------------------------------
        CountryId INT IDENTITY(1,1) NOT NULL,

        ----------------------------------------------------------------------
        -- Business Information
        ----------------------------------------------------------------------
        CountryCode CHAR(2) NOT NULL,

        CountryCode3 CHAR(3) NOT NULL,

        CountryName NVARCHAR(100) NOT NULL,

        ISDCode NVARCHAR(10) NULL,

        ----------------------------------------------------------------------
        -- Status
        ----------------------------------------------------------------------
        IsActive BIT NOT NULL
            CONSTRAINT DF_Master_Country_IsActive
            DEFAULT (1),

        ----------------------------------------------------------------------
        -- Audit
        ----------------------------------------------------------------------
        CreatedOn DATETIME2(7) NOT NULL
            CONSTRAINT DF_Master_Country_CreatedOn
            DEFAULT (SYSUTCDATETIME()),

        CreatedBy BIGINT NULL,

        ModifiedOn DATETIME2(7) NULL,

        ModifiedBy BIGINT NULL,

        ----------------------------------------------------------------------
        -- Concurrency
        ----------------------------------------------------------------------
        RowVersion ROWVERSION NOT NULL,

        ----------------------------------------------------------------------
        -- Primary Key
        ----------------------------------------------------------------------
        CONSTRAINT PK_Master_Country
            PRIMARY KEY CLUSTERED (CountryId),

        ----------------------------------------------------------------------
        -- Unique Constraints
        ----------------------------------------------------------------------
        CONSTRAINT UQ_Master_Country_Code
            UNIQUE (CountryCode),

        CONSTRAINT UQ_Master_Country_Code3
            UNIQUE (CountryCode3),

        CONSTRAINT UQ_Master_Country_Name
            UNIQUE (CountryName),

        ----------------------------------------------------------------------
        -- Check Constraints
        ----------------------------------------------------------------------
        CONSTRAINT CK_Master_Country_Code
            CHECK (LEN(TRIM(CountryCode)) = 2),

        CONSTRAINT CK_Master_Country_Code3
            CHECK (LEN(TRIM(CountryCode3)) = 3),

        CONSTRAINT CK_Master_Country_Name
            CHECK (LEN(TRIM(CountryName)) > 0)
    );
END;
GO