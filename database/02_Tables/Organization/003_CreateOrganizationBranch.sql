CREATE TABLE Organization.Branch
(
    BranchId        BIGINT IDENTITY(1,1)   NOT NULL,
    TenantId        BIGINT                  NOT NULL,
    ZoneId          BIGINT                  NULL,
    BranchCode      NVARCHAR(20)            NOT NULL,
    BranchName      NVARCHAR(200)           NOT NULL,
    IFSCCode        NVARCHAR(20)            NULL,
    AddressLine1    NVARCHAR(250)           NULL,
    AddressLine2    NVARCHAR(250)           NULL,
    CityId          INT                     NULL,
    StateId         INT                     NULL,
    CountryId       INT                     NULL,
    PinCode         NVARCHAR(10)            NULL,
    PhoneNumber     NVARCHAR(20)            NULL,
    Email           NVARCHAR(200)           NULL,
    IsActive        BIT                     NOT NULL DEFAULT (1),
    CreatedOn       DATETIME2(7)            NOT NULL DEFAULT (SYSUTCDATETIME()),
    CreatedBy       BIGINT                  NULL,
    ModifiedOn      DATETIME2(7)            NULL,
    ModifiedBy      BIGINT                  NULL,
    RowVersion      ROWVERSION,
    CONSTRAINT PK_Organization_Branch PRIMARY KEY CLUSTERED (BranchId),
    CONSTRAINT FK_Organization_Branch_Tenant FOREIGN KEY (TenantId)
        REFERENCES Platform.Tenant (TenantId),
    CONSTRAINT FK_Organization_Branch_Zone FOREIGN KEY (ZoneId)
        REFERENCES Organization.Zone (ZoneId),
    CONSTRAINT FK_Organization_Branch_City FOREIGN KEY (CityId)
        REFERENCES Master.City (CityId),
    CONSTRAINT FK_Organization_Branch_State FOREIGN KEY (StateId)
        REFERENCES Master.State (StateId),
    CONSTRAINT FK_Organization_Branch_Country FOREIGN KEY (CountryId)
        REFERENCES Master.Country (CountryId),
    CONSTRAINT UQ_Organization_Branch_Code UNIQUE (TenantId, BranchCode)
);