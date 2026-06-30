/******************************************************************************
Project      : Enterprise Banking Loan Management System
Module       : Master
Script No.   : 006
Script Name  : CreateMasterLoanApplicationStatus.sql
Author       : Ranjeet Batham
Description  : Creates the Master.LoanApplicationStatus table.
******************************************************************************/

------------------------------------------------------------
-- Create Table
------------------------------------------------------------
IF OBJECT_ID(N'Master.LoanApplicationStatus', N'U') IS NULL
BEGIN
    CREATE TABLE Master.LoanApplicationStatus
    (
        ----------------------------------------------------------------------
        -- Primary Key
        ----------------------------------------------------------------------
        LoanApplicationStatusId INT IDENTITY(1,1) NOT NULL,

        ----------------------------------------------------------------------
        -- Business Information
        ----------------------------------------------------------------------
        StatusCode NVARCHAR(20) NOT NULL,

        StatusName NVARCHAR(100) NOT NULL,

        Description NVARCHAR(500) NULL,

        DisplayOrder INT NOT NULL
            CONSTRAINT DF_Master_LoanApplicationStatus_DisplayOrder
            DEFAULT (1),

        IsFinalStatus BIT NOT NULL
            CONSTRAINT DF_Master_LoanApplicationStatus_IsFinalStatus
            DEFAULT (0),

        ----------------------------------------------------------------------
        -- Status
        ----------------------------------------------------------------------
        IsActive BIT NOT NULL
            CONSTRAINT DF_Master_LoanApplicationStatus_IsActive
            DEFAULT (1),

        ----------------------------------------------------------------------
        -- Audit
        ----------------------------------------------------------------------
        CreatedOn DATETIME2(7) NOT NULL
            CONSTRAINT DF_Master_LoanApplicationStatus_CreatedOn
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
        CONSTRAINT PK_Master_LoanApplicationStatus
            PRIMARY KEY CLUSTERED (LoanApplicationStatusId),

        CONSTRAINT UQ_Master_LoanApplicationStatus_Code
            UNIQUE (StatusCode),

        CONSTRAINT UQ_Master_LoanApplicationStatus_Name
            UNIQUE (StatusName),

        CONSTRAINT CK_Master_LoanApplicationStatus_StatusCode
            CHECK (LEN(TRIM(StatusCode)) > 0),

        CONSTRAINT CK_Master_LoanApplicationStatus_StatusName
            CHECK (LEN(TRIM(StatusName)) > 0),

        CONSTRAINT CK_Master_LoanApplicationStatus_DisplayOrder
            CHECK (DisplayOrder > 0)
    );
END;
GO