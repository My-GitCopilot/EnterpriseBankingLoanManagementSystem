using EnterpriseBanking.Application;
using EnterpriseBanking.Infrastructure;

namespace EnterpriseBanking.Api;

public static class DependencyInjection
{
    public static IServiceCollection AddApp(this IServiceCollection services, IConfiguration configuration)
    {
        ArgumentNullException.ThrowIfNull(services);
        ArgumentNullException.ThrowIfNull(configuration);
        services.AddInfrastructure(configuration)
            .AddApplication();
        // Register API services here
        return services;
    }
}

