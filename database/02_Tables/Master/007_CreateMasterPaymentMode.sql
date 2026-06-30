/******************************************************************************
Project      : Enterprise Banking Loan Management System
Module       : Master
Script No.   : 007
Script Name  : CreateMasterPaymentMode.sql
Author       : Ranjeet Batham
Description  : Creates the Master.PaymentMode table.
******************************************************************************/

------------------------------------------------------------
-- Create Table
------------------------------------------------------------
IF OBJECT_ID(N'Master.PaymentMode', N'U') IS NULL
BEGIN
    CREATE TABLE Master.PaymentMode
    (
        ----------------------------------------------------------------------
        -- Primary Key
        ----------------------------------------------------------------------
        PaymentModeId INT IDENTITY(1,1) NOT NULL,

        ----------------------------------------------------------------------
        -- Business Information
        ----------------------------------------------------------------------
        PaymentModeCode NVARCHAR(20) NOT NULL,

        PaymentModeName NVARCHAR(100) NOT NULL,

        Description NVARCHAR(500) NULL,

        DisplayOrder INT NOT NULL
            CONSTRAINT DF_Master_PaymentMode_DisplayOrder
            DEFAULT (1),

        IsOnline BIT NOT NULL
            CONSTRAINT DF_Master_PaymentMode_IsOnline
            DEFAULT (0),

        ----------------------------------------------------------------------
        -- Status
        ----------------------------------------------------------------------
        IsActive BIT NOT NULL
            CONSTRAINT DF_Master_PaymentMode_IsActive
            DEFAULT (1),

        ----------------------------------------------------------------------
        -- Audit
        ----------------------------------------------------------------------
        CreatedOn DATETIME2(7) NOT NULL
            CONSTRAINT DF_Master_PaymentMode_CreatedOn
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
        CONSTRAINT PK_Master_PaymentMode
            PRIMARY KEY CLUSTERED (PaymentModeId),

        CONSTRAINT UQ_Master_PaymentMode_Code
            UNIQUE (PaymentModeCode),

        CONSTRAINT UQ_Master_PaymentMode_Name
            UNIQUE (PaymentModeName),

        CONSTRAINT CK_Master_PaymentMode_Code
            CHECK (LEN(TRIM(PaymentModeCode)) > 0),

        CONSTRAINT CK_Master_PaymentMode_Name
            CHECK (LEN(TRIM(PaymentModeName)) > 0),

        CONSTRAINT CK_Master_PaymentMode_DisplayOrder
            CHECK (DisplayOrder > 0)
    );
END;
GO