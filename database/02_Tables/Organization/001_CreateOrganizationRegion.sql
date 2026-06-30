/******************************************************************************
Project      : Enterprise Banking Loan Management System
Module       : Organization
Script No.   : 001
Script Name  : CreateOrganizationRegion.sql
Author       : Ranjeet Batham
Description  : Creates the Organization.Region table.
******************************************************************************/

------------------------------------------------------------
-- Create Table
------------------------------------------------------------
IF OBJECT_ID(N'Organization.Region', N'U') IS NULL
BEGIN
    CREATE TABLE Organization.Region
    (
        ----------------------------------------------------------------------
        -- Primary Key
        ----------------------------------------------------------------------
        RegionId BIGINT IDENTITY(1,1) NOT NULL,

        ----------------------------------------------------------------------
        -- Foreign Key
        ----------------------------------------------------------------------
        TenantId BIGINT NOT NULL,

        ----------------------------------------------------------------------
        -- Business Information
        ----------------------------------------------------------------------
        RegionCode NVARCHAR(20) NOT NULL,

        RegionName NVARCHAR(150) NOT NULL,

        Description NVARCHAR(500) NULL,

        ----------------------------------------------------------------------
        -- Status
        ----------------------------------------------------------------------
        IsActive BIT NOT NULL
            CONSTRAINT DF_Organization_Region_IsActive
            DEFAULT (1),

        ----------------------------------------------------------------------
        -- Audit
        ----------------------------------------------------------------------
        CreatedOn DATETIME2(7) NOT NULL
            CONSTRAINT DF_Organization_Region_CreatedOn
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
        CONSTRAINT PK_Organization_Region
            PRIMARY KEY CLUSTERED (RegionId),

        ----------------------------------------------------------------------
        -- Foreign Keys
        ----------------------------------------------------------------------
        CONSTRAINT FK_Organization_Region_Tenant
            FOREIGN KEY (TenantId)
            REFERENCES Platform.Tenant (TenantId),

        ----------------------------------------------------------------------
        -- Unique Constraints
        ----------------------------------------------------------------------
        CONSTRAINT UQ_Organization_Region_Tenant_RegionCode
            UNIQUE (TenantId, RegionCode),

        CONSTRAINT UQ_Organization_Region_Tenant_RegionName
            UNIQUE (TenantId, RegionName),

        ----------------------------------------------------------------------
        -- Check Constraints
        ----------------------------------------------------------------------
        CONSTRAINT CK_Organization_Region_RegionCode
            CHECK (LEN(TRIM(RegionCode)) > 0),

        CONSTRAINT CK_Organization_Region_RegionName
            CHECK (LEN(TRIM(RegionName)) > 0)
    );
END;
GO
