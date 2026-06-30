using System;
using System.Collections.Generic;
using EnterpriseBanking.Infrastructure.Persistence.Entities;
using Microsoft.EntityFrameworkCore;

namespace EnterpriseBanking.Infrastructure.Persistence;

public partial class EnterpriseBankingDbContext : DbContext
{
    public EnterpriseBankingDbContext(DbContextOptions<EnterpriseBankingDbContext> options)
        : base(options)
    {
    }

    public virtual DbSet<Branch> Branches { get; set; }

    public virtual DbSet<City> Cities { get; set; }

    public virtual DbSet<Country> Countries { get; set; }

    public virtual DbSet<Currency> Currencies { get; set; }

    public virtual DbSet<LoanApplicationStatus> LoanApplicationStatuses { get; set; }

    public virtual DbSet<LoanType> LoanTypes { get; set; }

    public virtual DbSet<NumberSequence> NumberSequences { get; set; }

    public virtual DbSet<PaymentMode> PaymentModes { get; set; }

    public virtual DbSet<Permission> Permissions { get; set; }

    public virtual DbSet<RefreshToken> RefreshTokens { get; set; }

    public virtual DbSet<Region> Regions { get; set; }

    public virtual DbSet<Role> Roles { get; set; }

    public virtual DbSet<RolePermission> RolePermissions { get; set; }

    public virtual DbSet<State> States { get; set; }

    public virtual DbSet<Tenant> Tenants { get; set; }

    public virtual DbSet<User> Users { get; set; }

    public virtual DbSet<Zone> Zones { get; set; }

    protected override void OnModelCreating(ModelBuilder modelBuilder)
    {
        modelBuilder.Entity<Branch>(entity =>
        {
            entity.HasKey(e => e.BranchId).HasName("PK_Organization_Branch");

            entity.ToTable("Branch", "Organization");

            entity.HasIndex(e => new { e.TenantId, e.BranchCode }, "UQ_Organization_Branch_Code").IsUnique();

            entity.Property(e => e.AddressLine1).HasMaxLength(250);
            entity.Property(e => e.AddressLine2).HasMaxLength(250);
            entity.Property(e => e.BranchCode).HasMaxLength(20);
            entity.Property(e => e.BranchName).HasMaxLength(200);
            entity.Property(e => e.CreatedOn).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.Email).HasMaxLength(200);
            entity.Property(e => e.IFSCCode).HasMaxLength(20);
            entity.Property(e => e.IsActive).HasDefaultValue(true);
            entity.Property(e => e.PhoneNumber).HasMaxLength(20);
            entity.Property(e => e.PinCode).HasMaxLength(10);
            entity.Property(e => e.RowVersion)
                .IsRowVersion()
                .IsConcurrencyToken();

            entity.HasOne(d => d.City).WithMany(p => p.Branches)
                .HasForeignKey(d => d.CityId)
                .HasConstraintName("FK_Organization_Branch_City");

            entity.HasOne(d => d.Country).WithMany(p => p.Branches)
                .HasForeignKey(d => d.CountryId)
                .HasConstraintName("FK_Organization_Branch_Country");

            entity.HasOne(d => d.State).WithMany(p => p.Branches)
                .HasForeignKey(d => d.StateId)
                .HasConstraintName("FK_Organization_Branch_State");

            entity.HasOne(d => d.Tenant).WithMany(p => p.Branches)
                .HasForeignKey(d => d.TenantId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK_Organization_Branch_Tenant");

            entity.HasOne(d => d.Zone).WithMany(p => p.Branches)
                .HasForeignKey(d => d.ZoneId)
                .HasConstraintName("FK_Organization_Branch_Zone");
        });

        modelBuilder.Entity<City>(entity =>
        {
            entity.HasKey(e => e.CityId).HasName("PK_Master_City");

            entity.ToTable("City", "Master");

            entity.HasIndex(e => new { e.StateId, e.CityCode }, "UQ_Master_City_State_CityCode").IsUnique();

            entity.HasIndex(e => new { e.StateId, e.CityName }, "UQ_Master_City_State_CityName").IsUnique();

            entity.Property(e => e.CityCode).HasMaxLength(20);
            entity.Property(e => e.CityName).HasMaxLength(100);
            entity.Property(e => e.CreatedOn).HasDefaultValueSql("(sysutcdatetime())", "DF_Master_City_CreatedOn");
            entity.Property(e => e.IsActive).HasDefaultValue(true, "DF_Master_City_IsActive");
            entity.Property(e => e.RowVersion)
                .IsRowVersion()
                .IsConcurrencyToken();

            entity.HasOne(d => d.State).WithMany(p => p.Cities)
                .HasForeignKey(d => d.StateId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK_Master_City_State");
        });

        modelBuilder.Entity<Country>(entity =>
        {
            entity.HasKey(e => e.CountryId).HasName("PK_Master_Country");

            entity.ToTable("Country", "Master");

            entity.HasIndex(e => e.CountryCode, "UQ_Master_Country_Code").IsUnique();

            entity.HasIndex(e => e.CountryCode3, "UQ_Master_Country_Code3").IsUnique();

            entity.HasIndex(e => e.CountryName, "UQ_Master_Country_Name").IsUnique();

            entity.Property(e => e.CountryCode)
                .HasMaxLength(2)
                .IsUnicode(false)
                .IsFixedLength();
            entity.Property(e => e.CountryCode3)
                .HasMaxLength(3)
                .IsUnicode(false)
                .IsFixedLength();
            entity.Property(e => e.CountryName).HasMaxLength(100);
            entity.Property(e => e.CreatedOn).HasDefaultValueSql("(sysutcdatetime())", "DF_Master_Country_CreatedOn");
            entity.Property(e => e.ISDCode).HasMaxLength(10);
            entity.Property(e => e.IsActive).HasDefaultValue(true, "DF_Master_Country_IsActive");
            entity.Property(e => e.RowVersion)
                .IsRowVersion()
                .IsConcurrencyToken();
        });

        modelBuilder.Entity<Currency>(entity =>
        {
            entity.HasKey(e => e.CurrencyId).HasName("PK_Master_Currency");

            entity.ToTable("Currency", "Master");

            entity.HasIndex(e => e.CurrencyCode, "UQ_Master_Currency_Code").IsUnique();

            entity.HasIndex(e => e.CurrencyName, "UQ_Master_Currency_Name").IsUnique();

            entity.HasIndex(e => e.NumericCode, "UQ_Master_Currency_NumericCode").IsUnique();

            entity.Property(e => e.CreatedOn).HasDefaultValueSql("(sysutcdatetime())", "DF_Master_Currency_CreatedOn");
            entity.Property(e => e.CurrencyCode)
                .HasMaxLength(3)
                .IsUnicode(false)
                .IsFixedLength();
            entity.Property(e => e.CurrencyName).HasMaxLength(50);
            entity.Property(e => e.DecimalPlaces).HasDefaultValue((byte)2, "DF_Master_Currency_DecimalPlaces");
            entity.Property(e => e.IsActive).HasDefaultValue(true, "DF_Master_Currency_IsActive");
            entity.Property(e => e.NumericCode)
                .HasMaxLength(3)
                .IsUnicode(false)
                .IsFixedLength();
            entity.Property(e => e.RowVersion)
                .IsRowVersion()
                .IsConcurrencyToken();
            entity.Property(e => e.Symbol).HasMaxLength(10);
        });

        modelBuilder.Entity<LoanApplicationStatus>(entity =>
        {
            entity.HasKey(e => e.LoanApplicationStatusId).HasName("PK_Master_LoanApplicationStatus");

            entity.ToTable("LoanApplicationStatus", "Master");

            entity.HasIndex(e => e.StatusCode, "UQ_Master_LoanApplicationStatus_Code").IsUnique();

            entity.HasIndex(e => e.StatusName, "UQ_Master_LoanApplicationStatus_Name").IsUnique();

            entity.Property(e => e.CreatedOn).HasDefaultValueSql("(sysutcdatetime())", "DF_Master_LoanApplicationStatus_CreatedOn");
            entity.Property(e => e.Description).HasMaxLength(500);
            entity.Property(e => e.DisplayOrder).HasDefaultValue(1, "DF_Master_LoanApplicationStatus_DisplayOrder");
            entity.Property(e => e.IsActive).HasDefaultValue(true, "DF_Master_LoanApplicationStatus_IsActive");
            entity.Property(e => e.RowVersion)
                .IsRowVersion()
                .IsConcurrencyToken();
            entity.Property(e => e.StatusCode).HasMaxLength(20);
            entity.Property(e => e.StatusName).HasMaxLength(100);
        });

        modelBuilder.Entity<LoanType>(entity =>
        {
            entity.HasKey(e => e.LoanTypeId).HasName("PK_Master_LoanType");

            entity.ToTable("LoanType", "Master");

            entity.HasIndex(e => e.LoanTypeCode, "UQ_Master_LoanType_Code").IsUnique();

            entity.HasIndex(e => e.LoanTypeName, "UQ_Master_LoanType_Name").IsUnique();

            entity.Property(e => e.CreatedOn).HasDefaultValueSql("(sysutcdatetime())", "DF_Master_LoanType_CreatedOn");
            entity.Property(e => e.Description).HasMaxLength(500);
            entity.Property(e => e.DisplayOrder).HasDefaultValue(1, "DF_Master_LoanType_DisplayOrder");
            entity.Property(e => e.IsActive).HasDefaultValue(true, "DF_Master_LoanType_IsActive");
            entity.Property(e => e.LoanTypeCode).HasMaxLength(20);
            entity.Property(e => e.LoanTypeName).HasMaxLength(100);
            entity.Property(e => e.RowVersion)
                .IsRowVersion()
                .IsConcurrencyToken();
        });

        modelBuilder.Entity<NumberSequence>(entity =>
        {
            entity
                .HasNoKey()
                .ToTable("NumberSequence", "Platform");

            entity.Property(e => e.CreatedOn).HasDefaultValueSql("(sysutcdatetime())", "DF_Platform_NumberSequence_CreatedOn");
            entity.Property(e => e.IncrementBy).HasDefaultValue(1, "DF_Platform_NumberSequence_IncrementBy");
            entity.Property(e => e.IsActive).HasDefaultValue(true, "DF_Platform_NumberSequence_IsActive");
            entity.Property(e => e.NumberSequenceId).ValueGeneratedOnAdd();
            entity.Property(e => e.PaddingLength).HasDefaultValue(6, "DF_Platform_NumberSequence_PaddingLength");
            entity.Property(e => e.Prefix).HasMaxLength(50);
            entity.Property(e => e.ResetPolicy)
                .HasMaxLength(20)
                .HasDefaultValue("NEVER", "DF_Platform_NumberSequence_ResetPolicy");
            entity.Property(e => e.RowVersion)
                .IsRowVersion()
                .IsConcurrencyToken();
            entity.Property(e => e.SequenceCode).HasMaxLength(50);
        });

        modelBuilder.Entity<PaymentMode>(entity =>
        {
            entity.HasKey(e => e.PaymentModeId).HasName("PK_Master_PaymentMode");

            entity.ToTable("PaymentMode", "Master");

            entity.HasIndex(e => e.PaymentModeCode, "UQ_Master_PaymentMode_Code").IsUnique();

            entity.HasIndex(e => e.PaymentModeName, "UQ_Master_PaymentMode_Name").IsUnique();

            entity.Property(e => e.CreatedOn).HasDefaultValueSql("(sysutcdatetime())", "DF_Master_PaymentMode_CreatedOn");
            entity.Property(e => e.Description).HasMaxLength(500);
            entity.Property(e => e.DisplayOrder).HasDefaultValue(1, "DF_Master_PaymentMode_DisplayOrder");
            entity.Property(e => e.IsActive).HasDefaultValue(true, "DF_Master_PaymentMode_IsActive");
            entity.Property(e => e.PaymentModeCode).HasMaxLength(20);
            entity.Property(e => e.PaymentModeName).HasMaxLength(100);
            entity.Property(e => e.RowVersion)
                .IsRowVersion()
                .IsConcurrencyToken();
        });

        modelBuilder.Entity<Permission>(entity =>
        {
            entity.HasKey(e => e.PermissionId).HasName("PK_Security_Permission");

            entity.ToTable("Permission", "Security");

            entity.HasIndex(e => e.PermissionCode, "UQ_Security_Permission_Code").IsUnique();

            entity.Property(e => e.CreatedOn).HasDefaultValueSql("(sysutcdatetime())", "DF_Security_Permission_CreatedOn");
            entity.Property(e => e.Description).HasMaxLength(500);
            entity.Property(e => e.IsActive).HasDefaultValue(true, "DF_Security_Permission_IsActive");
            entity.Property(e => e.ModuleName).HasMaxLength(100);
            entity.Property(e => e.PermissionCode).HasMaxLength(100);
            entity.Property(e => e.PermissionName).HasMaxLength(200);
            entity.Property(e => e.RowVersion)
                .IsRowVersion()
                .IsConcurrencyToken();
        });

        modelBuilder.Entity<RefreshToken>(entity =>
        {
            entity.HasKey(e => e.RefreshTokenId).HasName("PK_Security_RefreshToken");

            entity.ToTable("RefreshToken", "Security");

            entity.HasIndex(e => e.Token, "UQ_Security_RefreshToken_Token").IsUnique();

            entity.Property(e => e.CreatedByIp).HasMaxLength(50);
            entity.Property(e => e.CreatedOn).HasDefaultValueSql("(sysutcdatetime())", "DF_Security_RefreshToken_CreatedOn");
            entity.Property(e => e.DeviceName).HasMaxLength(200);
            entity.Property(e => e.ReplacedByToken).HasMaxLength(500);
            entity.Property(e => e.RevokedReason).HasMaxLength(250);
            entity.Property(e => e.RowVersion)
                .IsRowVersion()
                .IsConcurrencyToken();
            entity.Property(e => e.Token).HasMaxLength(500);
            entity.Property(e => e.UserAgent).HasMaxLength(500);

            entity.HasOne(d => d.User).WithMany(p => p.RefreshTokens)
                .HasForeignKey(d => d.UserId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK_Security_RefreshToken_User");
        });

        modelBuilder.Entity<Region>(entity =>
        {
            entity.HasKey(e => e.RegionId).HasName("PK_Organization_Region");

            entity.ToTable("Region", "Organization");

            entity.HasIndex(e => new { e.TenantId, e.RegionCode }, "UQ_Organization_Region_Tenant_RegionCode").IsUnique();

            entity.HasIndex(e => new { e.TenantId, e.RegionName }, "UQ_Organization_Region_Tenant_RegionName").IsUnique();

            entity.Property(e => e.CreatedOn).HasDefaultValueSql("(sysutcdatetime())", "DF_Organization_Region_CreatedOn");
            entity.Property(e => e.Description).HasMaxLength(500);
            entity.Property(e => e.IsActive).HasDefaultValue(true, "DF_Organization_Region_IsActive");
            entity.Property(e => e.RegionCode).HasMaxLength(20);
            entity.Property(e => e.RegionName).HasMaxLength(150);
            entity.Property(e => e.RowVersion)
                .IsRowVersion()
                .IsConcurrencyToken();

            entity.HasOne(d => d.Tenant).WithMany(p => p.Regions)
                .HasForeignKey(d => d.TenantId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK_Organization_Region_Tenant");
        });

        modelBuilder.Entity<Role>(entity =>
        {
            entity.HasKey(e => e.RoleId).HasName("PK_Security_Role");

            entity.ToTable("Role", "Security");

            entity.HasIndex(e => new { e.TenantId, e.RoleCode }, "UQ_Security_Role_Tenant_RoleCode").IsUnique();

            entity.HasIndex(e => new { e.TenantId, e.RoleName }, "UQ_Security_Role_Tenant_RoleName").IsUnique();

            entity.Property(e => e.CreatedOn).HasDefaultValueSql("(sysutcdatetime())", "DF_Security_Role_CreatedOn");
            entity.Property(e => e.Description).HasMaxLength(500);
            entity.Property(e => e.IsActive).HasDefaultValue(true, "DF_Security_Role_IsActive");
            entity.Property(e => e.RoleCode).HasMaxLength(50);
            entity.Property(e => e.RoleName).HasMaxLength(150);
            entity.Property(e => e.RowVersion)
                .IsRowVersion()
                .IsConcurrencyToken();

            entity.HasOne(d => d.Tenant).WithMany(p => p.Roles)
                .HasForeignKey(d => d.TenantId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK_Security_Role_Tenant");
        });

        modelBuilder.Entity<RolePermission>(entity =>
        {
            entity.HasKey(e => e.RolePermissionId).HasName("PK_Security_RolePermission");

            entity.ToTable("RolePermission", "Security");

            entity.HasIndex(e => new { e.RoleId, e.PermissionId }, "UQ_Security_RolePermission_Role_Permission").IsUnique();

            entity.Property(e => e.AssignedOn).HasDefaultValueSql("(sysutcdatetime())", "DF_Security_RolePermission_AssignedOn");
            entity.Property(e => e.CreatedOn).HasDefaultValueSql("(sysutcdatetime())", "DF_Security_RolePermission_CreatedOn");
            entity.Property(e => e.IsActive).HasDefaultValue(true, "DF_Security_RolePermission_IsActive");
            entity.Property(e => e.RowVersion)
                .IsRowVersion()
                .IsConcurrencyToken();

            entity.HasOne(d => d.Permission).WithMany(p => p.RolePermissions)
                .HasForeignKey(d => d.PermissionId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK_Security_RolePermission_Permission");

            entity.HasOne(d => d.Role).WithMany(p => p.RolePermissions)
                .HasForeignKey(d => d.RoleId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK_Security_RolePermission_Role");
        });

        modelBuilder.Entity<State>(entity =>
        {
            entity.HasKey(e => e.StateId).HasName("PK_Master_State");

            entity.ToTable("State", "Master");

            entity.HasIndex(e => new { e.CountryId, e.StateCode }, "UQ_Master_State_Country_StateCode").IsUnique();

            entity.HasIndex(e => new { e.CountryId, e.StateName }, "UQ_Master_State_Country_StateName").IsUnique();

            entity.Property(e => e.CreatedOn).HasDefaultValueSql("(sysutcdatetime())", "DF_Master_State_CreatedOn");
            entity.Property(e => e.IsActive).HasDefaultValue(true, "DF_Master_State_IsActive");
            entity.Property(e => e.RowVersion)
                .IsRowVersion()
                .IsConcurrencyToken();
            entity.Property(e => e.StateCode).HasMaxLength(10);
            entity.Property(e => e.StateName).HasMaxLength(100);

            entity.HasOne(d => d.Country).WithMany(p => p.States)
                .HasForeignKey(d => d.CountryId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK_Master_State_Country");
        });

        modelBuilder.Entity<Tenant>(entity =>
        {
            entity.HasKey(e => e.TenantId).HasName("PK_Platform_Tenant");

            entity.ToTable("Tenant", "Platform");

            entity.HasIndex(e => e.TenantName, "IX_Platform_Tenant_TenantName");

            entity.HasIndex(e => e.TenantCode, "UQ_Platform_Tenant_TenantCode").IsUnique();

            entity.HasIndex(e => e.TenantName, "UQ_Platform_Tenant_TenantName").IsUnique();

            entity.Property(e => e.CountryCode)
                .HasMaxLength(2)
                .IsUnicode(false)
                .IsFixedLength()
                .HasDefaultValue("IN", "DF_Platform_Tenant_CountryCode");
            entity.Property(e => e.CreatedOn).HasDefaultValueSql("(sysutcdatetime())", "DF_Platform_Tenant_CreatedOn");
            entity.Property(e => e.CurrencyCode)
                .HasMaxLength(3)
                .IsUnicode(false)
                .IsFixedLength()
                .HasDefaultValue("INR", "DF_Platform_Tenant_CurrencyCode");
            entity.Property(e => e.Email).HasMaxLength(320);
            entity.Property(e => e.IsActive).HasDefaultValue(true, "DF_Platform_Tenant_IsActive");
            entity.Property(e => e.LegalName).HasMaxLength(300);
            entity.Property(e => e.LogoUrl).HasMaxLength(500);
            entity.Property(e => e.PhoneNumber).HasMaxLength(25);
            entity.Property(e => e.RowVersion)
                .IsRowVersion()
                .IsConcurrencyToken();
            entity.Property(e => e.ShortName).HasMaxLength(50);
            entity.Property(e => e.TenantCode).HasMaxLength(20);
            entity.Property(e => e.TenantName).HasMaxLength(200);
            entity.Property(e => e.TimeZone)
                .HasMaxLength(100)
                .HasDefaultValue("India Standard Time", "DF_Platform_Tenant_TimeZone");
            entity.Property(e => e.Website).HasMaxLength(500);
        });

        modelBuilder.Entity<User>(entity =>
        {
            entity.HasKey(e => e.UserId).HasName("PK_Security_User");

            entity.ToTable("User", "Security");

            entity.HasIndex(e => new { e.TenantId, e.Email }, "UQ_Security_User_Tenant_Email").IsUnique();

            entity.HasIndex(e => new { e.TenantId, e.UserName }, "UQ_Security_User_Tenant_UserName").IsUnique();

            entity.Property(e => e.CreatedOn).HasDefaultValueSql("(sysutcdatetime())", "DF_Security_User_CreatedOn");
            entity.Property(e => e.DisplayName).HasMaxLength(200);
            entity.Property(e => e.Email).HasMaxLength(200);
            entity.Property(e => e.FirstName).HasMaxLength(100);
            entity.Property(e => e.IsActive).HasDefaultValue(true, "DF_Security_User_IsActive");
            entity.Property(e => e.LastName).HasMaxLength(100);
            entity.Property(e => e.PasswordHash).HasMaxLength(500);
            entity.Property(e => e.PhoneNumber).HasMaxLength(20);
            entity.Property(e => e.RowVersion)
                .IsRowVersion()
                .IsConcurrencyToken();
            entity.Property(e => e.UserName).HasMaxLength(100);

            entity.HasOne(d => d.Tenant).WithMany(p => p.Users)
                .HasForeignKey(d => d.TenantId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK_Security_User_Tenant");
        });

        modelBuilder.Entity<Zone>(entity =>
        {
            entity.HasKey(e => e.ZoneId).HasName("PK_Organization_Zone");

            entity.ToTable("Zone", "Organization");

            entity.HasIndex(e => new { e.RegionId, e.ZoneCode }, "UQ_Organization_Zone_Region_ZoneCode").IsUnique();

            entity.HasIndex(e => new { e.RegionId, e.ZoneName }, "UQ_Organization_Zone_Region_ZoneName").IsUnique();

            entity.Property(e => e.CreatedOn).HasDefaultValueSql("(sysutcdatetime())", "DF_Organization_Zone_CreatedOn");
            entity.Property(e => e.Description).HasMaxLength(500);
            entity.Property(e => e.IsActive).HasDefaultValue(true, "DF_Organization_Zone_IsActive");
            entity.Property(e => e.RowVersion)
                .IsRowVersion()
                .IsConcurrencyToken();
            entity.Property(e => e.ZoneCode).HasMaxLength(20);
            entity.Property(e => e.ZoneName).HasMaxLength(150);

            entity.HasOne(d => d.Region).WithMany(p => p.Zones)
                .HasForeignKey(d => d.RegionId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK_Organization_Zone_Region");
        });

        OnModelCreatingPartial(modelBuilder);
    }

    partial void OnModelCreatingPartial(ModelBuilder modelBuilder);
}
