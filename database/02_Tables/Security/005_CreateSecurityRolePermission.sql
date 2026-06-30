/******************************************************************************
Project      : Enterprise Banking Loan Management System
Module       : Security
Script No.   : 003
Script Name  : CreateSecurityRolePermission.sql
Author       : Ranjeet Batham
Description  : Creates the Security.RolePermission table.
******************************************************************************/

------------------------------------------------------------
-- Create Table
------------------------------------------------------------
IF OBJECT_ID(N'Security.RolePermission', N'U') IS NULL
BEGIN
    CREATE TABLE Security.RolePermission
    (
        ----------------------------------------------------------------------
        -- Primary Key
        ----------------------------------------------------------------------
        RolePermissionId BIGINT IDENTITY(1,1) NOT NULL,

        ----------------------------------------------------------------------
        -- Foreign Keys
        ----------------------------------------------------------------------
        RoleId BIGINT NOT NULL,

        PermissionId BIGINT NOT NULL,

        ----------------------------------------------------------------------
        -- Business Information
        ----------------------------------------------------------------------
        AssignedOn DATETIME2(7) NOT NULL
            CONSTRAINT DF_Security_RolePermission_AssignedOn
            DEFAULT (SYSUTCDATETIME()),

        AssignedBy BIGINT NULL,

        ----------------------------------------------------------------------
        -- Status
        ----------------------------------------------------------------------
        IsActive BIT NOT NULL
            CONSTRAINT DF_Security_RolePermission_IsActive
            DEFAULT (1),

        ----------------------------------------------------------------------
        -- Audit
        ----------------------------------------------------------------------
        CreatedOn DATETIME2(7) NOT NULL
            CONSTRAINT DF_Security_RolePermission_CreatedOn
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
        CONSTRAINT PK_Security_RolePermission
            PRIMARY KEY CLUSTERED (RolePermissionId),

        ----------------------------------------------------------------------
        -- Foreign Keys
        ----------------------------------------------------------------------
        CONSTRAINT FK_Security_RolePermission_Role
            FOREIGN KEY (RoleId)
            REFERENCES Security.Role (RoleId),

        CONSTRAINT FK_Security_RolePermission_Permission
            FOREIGN KEY (PermissionId)
            REFERENCES Security.Permission (PermissionId),

        ----------------------------------------------------------------------
        -- Unique Constraints
        ----------------------------------------------------------------------
        CONSTRAINT UQ_Security_RolePermission_Role_Permission
            UNIQUE (RoleId, PermissionId)
    );
END;
GO