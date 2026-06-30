/******************************************************************************
Project      : Enterprise Banking Loan Management System
Module       : Platform
Script No.   : 002
Script Name  : CreatePlatformNumberSequence.sql
Author       : Ranjeet Batham
Description  : Creates the Platform.NumberSequence table.
******************************************************************************/

IF OBJECT_ID(N'Platform.NumberSequence', N'U') IS NULL
BEGIN
    CREATE TABLE Platform.NumberSequence
    (
        ----------------------------------------------------------------------
        -- Primary Key
        ----------------------------------------------------------------------
        NumberSequenceId BIGINT IDENTITY(1,1) NOT NULL,

        ----------------------------------------------------------------------
        -- Foreign Key
        ----------------------------------------------------------------------
        TenantId BIGINT NOT NULL,

        ----------------------------------------------------------------------
        -- Business Information
        ----------------------------------------------------------------------
        SequenceCode NVARCHAR(50) NOT NULL,
        Prefix NVARCHAR(50) NULL,

        CurrentValue BIGINT NOT NULL
            CONSTRAINT DF_Platform_NumberSequence_CurrentValue
            DEFAULT (0),

        IncrementBy INT NOT NULL
            CONSTRAINT DF_Platform_NumberSequence_IncrementBy
            DEFAULT (1),

        PaddingLength INT NOT NULL
            CONSTRAINT DF_Platform_NumberSequence_PaddingLength
            DEFAULT (6),

        ResetPolicy NVARCHAR(20) NOT NULL
            CONSTRAINT DF_Platform_NumberSequence_ResetPolicy
            DEFAULT ('NEVER'),

        LastResetDate DATE NULL,

        ----------------------------------------------------------------------
        -- Status
        ----------------------------------------------------------------------
        IsActive BIT NOT NULL
            CONSTRAINT DF_Platform_NumberSequence_IsActive
            DEFAULT (1),

        ----------------------------------------------------------------------
        -- Audit
        ----------------------------------------------------------------------
        CreatedOn DATETIME2(7) NOT NULL
            CONSTRAINT DF_Platform_NumberSequence_CreatedOn
            DEFAULT (SYSUTCDATETIME()),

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
        CONSTRAINT PK_Platform_NumberSequence
            PRIMARY KEY CLUSTERED (NumberSequenceId),

        CONSTRAINT FK_Platform_NumberSequence_Tenant
            FOREIGN KEY (TenantId)
            REFERENCES Platform.Tenant (TenantId),

        CONSTRAINT UQ_Platform_NumberSequence_Tenant_SequenceCode
            UNIQUE (TenantId, SequenceCode),

        ----------------------------------------------------------------------
        -- Check Constraints
        ----------------------------------------------------------------------
        CONSTRAINT CK_Platform_NumberSequence_ResetPolicy
            CHECK
            (
                ResetPolicy IN
                (
                    'NEVER',
                    'DAILY',
                    'MONTHLY',
                    'YEARLY',
                    'FINANCIAL_YEAR'
                )
            ),

        CONSTRAINT CK_Platform_NumberSequence_SequenceCode
            CHECK (LEN(TRIM(SequenceCode)) > 0),

        CONSTRAINT CK_Platform_NumberSequence_PaddingLength
            CHECK (PaddingLength > 0),

        CONSTRAINT CK_Platform_NumberSequence_IncrementBy
            CHECK (IncrementBy > 0)
    );
END;
GO
