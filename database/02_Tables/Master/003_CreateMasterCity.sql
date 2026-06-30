/******************************************************************************
Project      : Enterprise Banking Loan Management System
Module       : Master
Script No.   : 003
Script Name  : CreateMasterCity.sql
Author       : Ranjeet Batham
Description  : Creates the Master.City table.
******************************************************************************/

------------------------------------------------------------
-- Create Table
------------------------------------------------------------
IF OBJECT_ID(N'Master.City', N'U') IS NULL
BEGIN
    CREATE TABLE Master.City
    (
        ----------------------------------------------------------------------
        -- Primary Key
        ----------------------------------------------------------------------
        CityId INT IDENTITY(1,1) NOT NULL,

        ----------------------------------------------------------------------
        -- Foreign Key
        ----------------------------------------------------------------------
        StateId INT NOT NULL,

        ----------------------------------------------------------------------
        -- Business Information
        ----------------------------------------------------------------------
        CityCode NVARCHAR(20) NULL,

        CityName NVARCHAR(100) NOT NULL,

        ----------------------------------------------------------------------
        -- Status
        ----------------------------------------------------------------------
        IsActive BIT NOT NULL
            CONSTRAINT DF_Master_City_IsActive
            DEFAULT (1),

        ----------------------------------------------------------------------
        -- Audit
        ----------------------------------------------------------------------
        CreatedOn DATETIME2(7) NOT NULL
            CONSTRAINT DF_Master_City_CreatedOn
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
        CONSTRAINT PK_Master_City
            PRIMARY KEY CLUSTERED (CityId),

        ----------------------------------------------------------------------
        -- Foreign Key
        ----------------------------------------------------------------------
        CONSTRAINT FK_Master_City_State
            FOREIGN KEY (StateId)
            REFERENCES Master.State (StateId),

        ----------------------------------------------------------------------
        -- Unique Constraints
        ----------------------------------------------------------------------
        CONSTRAINT UQ_Master_City_State_CityName
            UNIQUE (StateId, CityName),

        CONSTRAINT UQ_Master_City_State_CityCode
            UNIQUE (StateId, CityCode),

        ----------------------------------------------------------------------
        -- Check Constraints
        ----------------------------------------------------------------------
        CONSTRAINT CK_Master_City_CityName
            CHECK (LEN(TRIM(CityName)) > 0)
    );
END;
GO