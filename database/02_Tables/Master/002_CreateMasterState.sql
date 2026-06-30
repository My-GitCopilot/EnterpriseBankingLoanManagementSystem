/******************************************************************************
Project      : Enterprise Banking Loan Management System
Module       : Master
Script No.   : 002
Script Name  : CreateMasterState.sql
Author       : Ranjeet Batham
Description  : Creates the Master.State table.
******************************************************************************/

------------------------------------------------------------
-- Create Table
------------------------------------------------------------
IF OBJECT_ID(N'Master.State', N'U') IS NULL
BEGIN
    CREATE TABLE Master.State
    (
        ----------------------------------------------------------------------
        -- Primary Key
        ----------------------------------------------------------------------
        StateId INT IDENTITY(1,1) NOT NULL,

        ----------------------------------------------------------------------
        -- Foreign Key
        ----------------------------------------------------------------------
        CountryId INT NOT NULL,

        ----------------------------------------------------------------------
        -- Business Information
        ----------------------------------------------------------------------
        StateCode NVARCHAR(10) NOT NULL,

        StateName NVARCHAR(100) NOT NULL,

        ----------------------------------------------------------------------
        -- Status
        ----------------------------------------------------------------------
        IsActive BIT NOT NULL
            CONSTRAINT DF_Master_State_IsActive
            DEFAULT (1),

        ----------------------------------------------------------------------
        -- Audit
        ----------------------------------------------------------------------
        CreatedOn DATETIME2(7) NOT NULL
            CONSTRAINT DF_Master_State_CreatedOn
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
        CONSTRAINT PK_Master_State
            PRIMARY KEY CLUSTERED (StateId),

        ----------------------------------------------------------------------
        -- Foreign Key
        ----------------------------------------------------------------------
        CONSTRAINT FK_Master_State_Country
            FOREIGN KEY (CountryId)
            REFERENCES Master.Country (CountryId),

        ----------------------------------------------------------------------
        -- Unique Constraints
        ----------------------------------------------------------------------
        CONSTRAINT UQ_Master_State_Country_StateCode
            UNIQUE (CountryId, StateCode),

        CONSTRAINT UQ_Master_State_Country_StateName
            UNIQUE (CountryId, StateName),

        ----------------------------------------------------------------------
        -- Check Constraints
        ----------------------------------------------------------------------
        CONSTRAINT CK_Master_State_StateCode
            CHECK (LEN(TRIM(StateCode)) > 0),

        CONSTRAINT CK_Master_State_StateName
            CHECK (LEN(TRIM(StateName)) > 0)
    );
END;
GO
