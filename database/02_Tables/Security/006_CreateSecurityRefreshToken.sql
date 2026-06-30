/******************************************************************************
Project      : Enterprise Banking Loan Management System
Module       : Security
Script No.   : 006
Script Name  : CreateSecurityRefreshToken.sql
Author       : Ranjeet Batham
Description  : Creates the Security.RefreshToken table.
******************************************************************************/

------------------------------------------------------------
-- Create Table
------------------------------------------------------------
IF OBJECT_ID(N'Security.RefreshToken', N'U') IS NULL
BEGIN
    CREATE TABLE Security.RefreshToken
    (
        ----------------------------------------------------------------------
        -- Primary Key
        ----------------------------------------------------------------------
        RefreshTokenId BIGINT IDENTITY(1,1) NOT NULL,

        ----------------------------------------------------------------------
        -- Foreign Key
        ----------------------------------------------------------------------
        UserId BIGINT NOT NULL,

        ----------------------------------------------------------------------
        -- Token Information
        ----------------------------------------------------------------------
        Token NVARCHAR(500) NOT NULL,

        ExpiresOn DATETIME2(7) NOT NULL,

        IsRevoked BIT NOT NULL
            CONSTRAINT DF_Security_RefreshToken_IsRevoked
            DEFAULT (0),

        RevokedOn DATETIME2(7) NULL,

        RevokedReason NVARCHAR(250) NULL,

        ReplacedByToken NVARCHAR(500) NULL,

        ----------------------------------------------------------------------
        -- Client Information
        ----------------------------------------------------------------------
        CreatedByIp NVARCHAR(50) NULL,

        UserAgent NVARCHAR(500) NULL,

        DeviceName NVARCHAR(200) NULL,

        ----------------------------------------------------------------------
        -- Audit
        ----------------------------------------------------------------------
        CreatedOn DATETIME2(7) NOT NULL
            CONSTRAINT DF_Security_RefreshToken_CreatedOn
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
        CONSTRAINT PK_Security_RefreshToken
            PRIMARY KEY CLUSTERED (RefreshTokenId),

        CONSTRAINT FK_Security_RefreshToken_User
            FOREIGN KEY (UserId)
            REFERENCES Security.[User](UserId),

        CONSTRAINT UQ_Security_RefreshToken_Token
            UNIQUE (Token),

        CONSTRAINT CK_Security_RefreshToken_Expiry
            CHECK (ExpiresOn > CreatedOn)
    );
END;
GO