/******************************************************************************
Project      : Enterprise Banking Loan Management System
Module       : Security
Script No.   : 001
Script Name  : CreateSecurityRole.sql
Author       : Ranjeet Batham
Description  : Creates the Security.Role table.
******************************************************************************/

------------------------------------------------------------
-- Create Table
------------------------------------------------------------
IF OBJECT_ID(N'Security.Role', N'U') IS NULL
BEGIN
    CREATE TABLE Security.Role
    (
        ----------------------------------------------------------------------
        -- Primary Key
        ----------------------------------------------------------------------
        RoleId                  BIGINT IDENTITY(1,1) NOT NULL,

        ----------------------------------------------------------------------
        -- Foreign Key
        ----------------------------------------------------------------------
        TenantId               BIGINT NOT NULL,

        ----------------------------------------------------------------------
        -- Business Information
        ----------------------------------------------------------------------
        RoleCode               NVARCHAR(50) NOT NULL,
        RoleName               NVARCHAR(150) NOT NULL,
        Description            NVARCHAR(500) NULL,

        ----------------------------------------------------------------------
        -- Status
        ----------------------------------------------------------------------
        IsSystemRole           BIT NOT NULL
            CONSTRAINT DF_Security_Role_IsSystemRole
            DEFAULT (0),

        IsActive               BIT NOT NULL
            CONSTRAINT DF_Security_Role_IsActive
            DEFAULT (1),

        ----------------------------------------------------------------------
        -- Audit
        ----------------------------------------------------------------------
        CreatedOn              DATETIME2(7) NOT NULL
            CONSTRAINT DF_Security_Role_CreatedOn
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
        CONSTRAINT PK_Security_Role
            PRIMARY KEY CLUSTERED (RoleId),

        ----------------------------------------------------------------------
        -- Foreign Keys
        ----------------------------------------------------------------------
        CONSTRAINT FK_Security_Role_Tenant
            FOREIGN KEY (TenantId)
            REFERENCES Platform.Tenant (TenantId),

        ----------------------------------------------------------------------
        -- Unique Constraints
        ----------------------------------------------------------------------
        CONSTRAINT UQ_Security_Role_Tenant_RoleCode
            UNIQUE (TenantId, RoleCode),

        CONSTRAINT UQ_Security_Role_Tenant_RoleName
            UNIQUE (TenantId, RoleName),

        ----------------------------------------------------------------------
        -- Check Constraints
        ----------------------------------------------------------------------
        CONSTRAINT CK_Security_Role_RoleCode
            CHECK (LEN(TRIM(RoleCode)) > 0),

        CONSTRAINT CK_Security_Role_RoleName
            CHECK (LEN(TRIM(RoleName)) > 0)
    );
END;
GO