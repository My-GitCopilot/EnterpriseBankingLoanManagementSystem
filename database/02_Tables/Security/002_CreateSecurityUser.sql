/******************************************************************************
Project      : Enterprise Banking Loan Management System
Module       : Security
Script No.   : 002
Script Name  : CreateSecurityUser.sql
Author       : Ranjeet Batham
Description  : Creates the Security.User table.
******************************************************************************/

IF OBJECT_ID(N'Security.[User]', N'U') IS NULL
BEGIN
    CREATE TABLE Security.[User]
    (
        ----------------------------------------------------------------------
        -- Primary Key
        ----------------------------------------------------------------------
        UserId BIGINT IDENTITY(1,1) NOT NULL,

        ----------------------------------------------------------------------
        -- Foreign Key
        ----------------------------------------------------------------------
        TenantId BIGINT NOT NULL,

        ----------------------------------------------------------------------
        -- Business Information
        ----------------------------------------------------------------------
        UserName NVARCHAR(100) NOT NULL,
        Email NVARCHAR(200) NOT NULL,
        PhoneNumber NVARCHAR(20) NULL,

        PasswordHash NVARCHAR(500) NOT NULL,

        FirstName NVARCHAR(100) NULL,
        LastName NVARCHAR(100) NULL,
        DisplayName NVARCHAR(200) NULL,

        ----------------------------------------------------------------------
        -- Security
        ----------------------------------------------------------------------
        IsEmailVerified BIT NOT NULL
            CONSTRAINT DF_Security_User_IsEmailVerified DEFAULT (0),

        IsPhoneVerified BIT NOT NULL
            CONSTRAINT DF_Security_User_IsPhoneVerified DEFAULT (0),

        FailedLoginAttempts INT NOT NULL
            CONSTRAINT DF_Security_User_FailedLoginAttempts DEFAULT (0),

        LockoutEndOn DATETIME2(7) NULL,

        LastLoginOn DATETIME2(7) NULL,

        ----------------------------------------------------------------------
        -- Status
        ----------------------------------------------------------------------
        IsActive BIT NOT NULL
            CONSTRAINT DF_Security_User_IsActive DEFAULT (1),

        ----------------------------------------------------------------------
        -- Audit
        ----------------------------------------------------------------------
        CreatedOn DATETIME2(7) NOT NULL
            CONSTRAINT DF_Security_User_CreatedOn DEFAULT (SYSUTCDATETIME()),

        CreatedBy BIGINT NULL,
        ModifiedOn DATETIME2(7) NULL,
        ModifiedBy BIGINT NULL,

        ----------------------------------------------------------------------
        -- Concurrency
        ----------------------------------------------------------------------
        RowVersion ROWVERSION NOT NULL,

        ----------------------------------------------------------------------
        -- Keys
        ----------------------------------------------------------------------
        CONSTRAINT PK_Security_User
            PRIMARY KEY CLUSTERED (UserId),

        CONSTRAINT FK_Security_User_Tenant
            FOREIGN KEY (TenantId)
            REFERENCES Platform.Tenant (TenantId),

        ----------------------------------------------------------------------
        -- Unique Constraints
        ----------------------------------------------------------------------
        CONSTRAINT UQ_Security_User_Tenant_UserName
            UNIQUE (TenantId, UserName),

        CONSTRAINT UQ_Security_User_Tenant_Email
            UNIQUE (TenantId, Email),

        ----------------------------------------------------------------------
        -- Check Constraints
        ----------------------------------------------------------------------
        CONSTRAINT CK_Security_User_UserName
            CHECK (LEN(TRIM(UserName)) > 0),

        CONSTRAINT CK_Security_User_Email
            CHECK (LEN(TRIM(Email)) > 0),

        CONSTRAINT CK_Security_User_FailedLoginAttempts
            CHECK (FailedLoginAttempts >= 0)
    );
END;
GO
