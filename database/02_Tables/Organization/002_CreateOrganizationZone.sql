/******************************************************************************
Project      : Enterprise Banking Loan Management System
Module       : Organization
Script No.   : 002
Script Name  : CreateOrganizationZone.sql
Author       : Ranjeet Batham
Description  : Creates the Organization.Zone table.
******************************************************************************/

------------------------------------------------------------
-- Create Table
------------------------------------------------------------
IF OBJECT_ID(N'Organization.Zone', N'U') IS NULL
BEGIN
    CREATE TABLE Organization.Zone
    (
        ----------------------------------------------------------------------
        -- Primary Key
        ----------------------------------------------------------------------
        ZoneId BIGINT IDENTITY(1,1) NOT NULL,

        ----------------------------------------------------------------------
        -- Foreign Key
        ----------------------------------------------------------------------
        RegionId BIGINT NOT NULL,

        ----------------------------------------------------------------------
        -- Business Information
        ----------------------------------------------------------------------
        ZoneCode NVARCHAR(20) NOT NULL,

        ZoneName NVARCHAR(150) NOT NULL,

        Description NVARCHAR(500) NULL,

        ----------------------------------------------------------------------
        -- Status
        ----------------------------------------------------------------------
        IsActive BIT NOT NULL
            CONSTRAINT DF_Organization_Zone_IsActive
            DEFAULT (1),

        ----------------------------------------------------------------------
        -- Audit
        ----------------------------------------------------------------------
        CreatedOn DATETIME2(7) NOT NULL
            CONSTRAINT DF_Organization_Zone_CreatedOn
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
        CONSTRAINT PK_Organization_Zone
            PRIMARY KEY CLUSTERED (ZoneId),

        ----------------------------------------------------------------------
        -- Foreign Keys
        ----------------------------------------------------------------------
        CONSTRAINT FK_Organization_Zone_Region
            FOREIGN KEY (RegionId)
            REFERENCES Organization.Region (RegionId),

        ----------------------------------------------------------------------
        -- Unique Constraints
        ----------------------------------------------------------------------
        CONSTRAINT UQ_Organization_Zone_Region_ZoneCode
            UNIQUE (RegionId, ZoneCode),

        CONSTRAINT UQ_Organization_Zone_Region_ZoneName
            UNIQUE (RegionId, ZoneName),

        ----------------------------------------------------------------------
        -- Check Constraints
        ----------------------------------------------------------------------
        CONSTRAINT CK_Organization_Zone_ZoneCode
            CHECK (LEN(TRIM(ZoneCode)) > 0),

        CONSTRAINT CK_Organization_Zone_ZoneName
            CHECK (LEN(TRIM(ZoneName)) > 0)
    );
END;
GO
