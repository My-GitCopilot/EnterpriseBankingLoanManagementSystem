/******************************************************************************
Project      : Enterprise Banking Loan Management System
Module       : Security
Script No.   : 004
Script Name  : CreateSecurityUserRole.sql
Author       : Ranjeet Batham
Description  : Creates the Security.UserRole table.
******************************************************************************/

IF OBJECT_ID(N'Security.UserRole', N'U') IS NULL
BEGIN
    CREATE TABLE Security.UserRole
    (
        ----------------------------------------------------------------------
        -- Primary Key
        ----------------------------------------------------------------------
        UserRoleId BIGINT IDENTITY(1,1) NOT NULL,

        ----------------------------------------------------------------------
        -- Foreign Keys
        ----------------------------------------------------------------------
        UserId BIGINT NOT NULL,

        RoleId BIGINT NOT NULL,

        ----------------------------------------------------------------------
        -- Business Information
        ----------------------------------------------------------------------
        AssignedOn DATETIME2(7) NOT NULL
            CONSTRAINT DF_Security_UserRole_AssignedOn
            DEFAULT (SYSUTCDATETIME()),

        AssignedBy BIGINT NULL,

        ----------------------------------------------------------------------
        -- Status
        ----------------------------------------------------------------------
        IsActive BIT NOT NULL
            CONSTRAINT DF_Security_UserRole_IsActive
            DEFAULT (1),

        ----------------------------------------------------------------------
        -- Audit
        ----------------------------------------------------------------------
        CreatedOn DATETIME2(7) NOT NULL
            CONSTRAINT DF_Security_UserRole_CreatedOn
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
        CONSTRAINT PK_Security_UserRole
            PRIMARY KEY CLUSTERED (UserRoleId),

        ----------------------------------------------------------------------
        -- Foreign Keys
        ----------------------------------------------------------------------
        CONSTRAINT FK_Security_UserRole_User
            FOREIGN KEY (UserId)
            REFERENCES Security.[User] (UserId),

        CONSTRAINT FK_Security_UserRole_Role
            FOREIGN KEY (RoleId)
            REFERENCES Security.Role (RoleId),

        ----------------------------------------------------------------------
        -- Unique Constraints
        ----------------------------------------------------------------------
        CONSTRAINT UQ_Security_UserRole_User_Role
            UNIQUE (UserId, RoleId)
    );
END;
GO
