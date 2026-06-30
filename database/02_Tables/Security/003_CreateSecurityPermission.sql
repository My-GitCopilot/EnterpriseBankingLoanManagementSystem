/******************************************************************************
Project      : Enterprise Banking Loan Management System
Module       : Security
Script No.   : 003
Script Name  : CreateSecurityPermission.sql
Author       : Ranjeet Batham
Description  : Creates the Security.Permission table.
******************************************************************************/

IF OBJECT_ID(N'Security.Permission', N'U') IS NULL
BEGIN
    CREATE TABLE Security.Permission
    (
        ----------------------------------------------------------------------
        -- Primary Key
        ----------------------------------------------------------------------
        PermissionId           BIGINT IDENTITY(1,1) NOT NULL,

        ----------------------------------------------------------------------
        -- Business Information
        ----------------------------------------------------------------------
        PermissionCode         NVARCHAR(100) NOT NULL,
        PermissionName         NVARCHAR(200) NOT NULL,
        ModuleName             NVARCHAR(100) NOT NULL,
        Description            NVARCHAR(500) NULL,

        ----------------------------------------------------------------------
        -- Status
        ----------------------------------------------------------------------
        IsActive               BIT NOT NULL
            CONSTRAINT DF_Security_Permission_IsActive
            DEFAULT (1),

        ----------------------------------------------------------------------
        -- Audit
        ----------------------------------------------------------------------
        CreatedOn              DATETIME2(7) NOT NULL
            CONSTRAINT DF_Security_Permission_CreatedOn
            DEFAULT (SYSUTCDATETIME()),

        CreatedBy              BIGINT NULL,

        ModifiedOn             DATETIME2(7) NULL,

        ModifiedBy             BIGINT NULL,

        ----------------------------------------------------------------------
        -- Concurrency
        ----------------------------------------------------------------------
        RowVersion             ROWVERSION NOT NULL,

        ----------------------------------------------------------------------
        -- Primary Key
        ----------------------------------------------------------------------
        CONSTRAINT PK_Security_Permission
            PRIMARY KEY CLUSTERED (PermissionId),

        ----------------------------------------------------------------------
        -- Unique Constraints
        ----------------------------------------------------------------------
        CONSTRAINT UQ_Security_Permission_Code
            UNIQUE (PermissionCode),

        ----------------------------------------------------------------------
        -- Check Constraints
        ----------------------------------------------------------------------
        CONSTRAINT CK_Security_Permission_Code
            CHECK (LEN(TRIM(PermissionCode)) > 0),

        CONSTRAINT CK_Security_Permission_Name
            CHECK (LEN(TRIM(PermissionName)) > 0),

        CONSTRAINT CK_Security_Permission_Module
            CHECK (LEN(TRIM(ModuleName)) > 0)
    );
END;
GO
