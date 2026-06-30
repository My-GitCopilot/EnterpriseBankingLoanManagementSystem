
namespace EnterpriseBanking.Infrastructure.Configuration;

public sealed class DatabaseSettings
{
    public const string SectionName = "DatabaseSettings";

    public string ConnectionString { get; set; } = string.Empty;

    public int CommandTimeout { get; set; }

    public bool EnableSensitiveDataLogging { get; set; }
}
