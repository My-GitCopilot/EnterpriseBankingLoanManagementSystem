/******************************************************************************
Project      : Enterprise Banking Loan Management System
Module       : Platform
Script No.   : 003
Script Name  : CreatePlatformTenant.sql
Author       : Ranjeet Batham
Description  : Creates the Platform.Tenant table.
******************************************************************************/

------------------------------------------------------------
-- Create Schema
------------------------------------------------------------
IF NOT EXISTS (SELECT 1
               FROM sys.schemas
               WHERE name = 'Platform')
BEGIN
    EXEC ('CREATE SCHEMA Platform');
END;
GO

------------------------------------------------------------
-- Create Table
------------------------------------------------------------
IF OBJECT_ID('Platform.Tenant', 'U') IS NULL
BEGIN
    CREATE TABLE Platform.Tenant
    (
        ----------------------------------------------------------------------
        -- Primary Key
        ----------------------------------------------------------------------
        TenantId            BIGINT IDENTITY(1,1) NOT NULL,

        ----------------------------------------------------------------------
        -- Business Information
        ----------------------------------------------------------------------
        TenantCode          NVARCHAR(20)  NOT NULL,
        TenantName          NVARCHAR(200) NOT NULL,
        LegalName           NVARCHAR(300) NOT NULL,
        ShortName           NVARCHAR(50) NULL,

        Email               NVARCHAR(320) NULL,
        PhoneNumber         NVARCHAR(25) NULL,
        Website             NVARCHAR(500) NULL,
        LogoUrl             NVARCHAR(500) NULL,

        TimeZone            NVARCHAR(100) NOT NULL
            CONSTRAINT DF_Platform_Tenant_TimeZone
            DEFAULT ('India Standard Time'),

        CurrencyCode        CHAR(3) NOT NULL
            CONSTRAINT DF_Platform_Tenant_CurrencyCode
            DEFAULT ('INR'),

        CountryCode         CHAR(2) NOT NULL
            CONSTRAINT DF_Platform_Tenant_CountryCode
            DEFAULT ('IN'),

        ----------------------------------------------------------------------
        -- Status
        ----------------------------------------------------------------------
        IsActive            BIT NOT NULL
            CONSTRAINT DF_Platform_Tenant_IsActive
            DEFAULT (1),

        IsDeleted           BIT NOT NULL
            CONSTRAINT DF_Platform_Tenant_IsDeleted
            DEFAULT (0),

        ----------------------------------------------------------------------
        -- Audit
        ----------------------------------------------------------------------
        CreatedOn           DATETIME2(7) NOT NULL
            CONSTRAINT DF_Platform_Tenant_CreatedOn
            DEFAULT (SYSUTCDATETIME()),

        CreatedBy           BIGINT NULL,

        ModifiedOn          DATETIME2(7) NULL,

        ModifiedBy          BIGINT NULL,

        ----------------------------------------------------------------------
        -- Concurrency
        ----------------------------------------------------------------------
        RowVersion          ROWVERSION NOT NULL,

        ----------------------------------------------------------------------
        -- Constraints
        ----------------------------------------------------------------------
        CONSTRAINT PK_Platform_Tenant
            PRIMARY KEY CLUSTERED (TenantId),

        CONSTRAINT UQ_Platform_Tenant_TenantCode
            UNIQUE (TenantCode),

        CONSTRAINT UQ_Platform_Tenant_TenantName
            UNIQUE (TenantName),

        CONSTRAINT CK_Platform_Tenant_TenantCode
            CHECK (LEN(LTRIM(RTRIM(TenantCode))) > 0),

        CONSTRAINT CK_Platform_Tenant_TenantName
            CHECK (LEN(LTRIM(RTRIM(TenantName))) > 0)
    );
END;
GO

------------------------------------------------------------
-- Indexes
------------------------------------------------------------

IF NOT EXISTS
(
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IX_Platform_Tenant_TenantName'
      AND object_id = OBJECT_ID('Platform.Tenant')
)
BEGIN
    CREATE NONCLUSTERED INDEX IX_Platform_Tenant_TenantName
        ON Platform.Tenant (TenantName);
END;
GO