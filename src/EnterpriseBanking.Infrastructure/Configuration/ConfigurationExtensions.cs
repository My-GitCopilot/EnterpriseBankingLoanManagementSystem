using Microsoft.Extensions.Configuration;
using Microsoft.Extensions.DependencyInjection;

namespace EnterpriseBanking.Infrastructure.Configuration;

public static class ConfigurationExtensions
{
    public static IServiceCollection AddDatabaseSettings(
        this IServiceCollection services,
        IConfiguration configuration)
    {
        services.AddOptions<DatabaseSettings>()
                .Bind(configuration.GetSection(DatabaseSettings.SectionName))
                .ValidateOnStart();

        return services;
    }
}
