/******************************************************************************
Project      : Enterprise Banking Loan Management System
Module       : Master
Script No.   : 005
Script Name  : CreateMasterLoanType.sql
Author       : Ranjeet Batham
Description  : Creates the Master.LoanType table.
******************************************************************************/

------------------------------------------------------------
-- Create Table
------------------------------------------------------------
IF OBJECT_ID(N'Master.LoanType', N'U') IS NULL
BEGIN
    CREATE TABLE Master.LoanType
    (
        ----------------------------------------------------------------------
        -- Primary Key
        ----------------------------------------------------------------------
        LoanTypeId INT IDENTITY(1,1) NOT NULL,

        ----------------------------------------------------------------------
        -- Business Information
        ----------------------------------------------------------------------
        LoanTypeCode NVARCHAR(20) NOT NULL,

        LoanTypeName NVARCHAR(100) NOT NULL,

        Description NVARCHAR(500) NULL,

        DisplayOrder INT NOT NULL
            CONSTRAINT DF_Master_LoanType_DisplayOrder
            DEFAULT (1),

        IsSecured BIT NOT NULL
            CONSTRAINT DF_Master_LoanType_IsSecured
            DEFAULT (0),

        ----------------------------------------------------------------------
        -- Status
        ----------------------------------------------------------------------
        IsActive BIT NOT NULL
            CONSTRAINT DF_Master_LoanType_IsActive
            DEFAULT (1),

        ----------------------------------------------------------------------
        -- Audit
        ----------------------------------------------------------------------
        CreatedOn DATETIME2(7) NOT NULL
            CONSTRAINT DF_Master_LoanType_CreatedOn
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
        CONSTRAINT PK_Master_LoanType
            PRIMARY KEY CLUSTERED (LoanTypeId),

        CONSTRAINT UQ_Master_LoanType_Code
            UNIQUE (LoanTypeCode),

        CONSTRAINT UQ_Master_LoanType_Name
            UNIQUE (LoanTypeName),

        CONSTRAINT CK_Master_LoanType_Code
            CHECK (LEN(TRIM(LoanTypeCode)) > 0),

        CONSTRAINT CK_Master_LoanType_Name
            CHECK (LEN(TRIM(LoanTypeName)) > 0),

        CONSTRAINT CK_Master_LoanType_DisplayOrder
            CHECK (DisplayOrder > 0)
    );
END;
GO