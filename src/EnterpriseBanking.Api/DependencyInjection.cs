using EnterpriseBanking.Application;
using EnterpriseBanking.Infrastructure;

namespace EnterpriseBanking.Api;

public static class DependencyInjection
{
    public static IServiceCollection AddApp(this IServiceCollection services)
    {
        ArgumentNullException.ThrowIfNull(services);
        services.AddInfrastructure()
            .AddApplication();
        // Register API services here
        return services;
    }
}

