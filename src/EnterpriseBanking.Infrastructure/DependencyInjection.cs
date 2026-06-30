
using EnterpriseBanking.Infrastructure.Configuration;
using EnterpriseBanking.Infrastructure.Persistence;
using Microsoft.EntityFrameworkCore;
using Microsoft.Extensions.Configuration;
using Microsoft.Extensions.DependencyInjection;
using Microsoft.Extensions.Options;

namespace EnterpriseBanking.Infrastructure;

public static class DependencyInjection
{
    public static IServiceCollection AddInfrastructure(this IServiceCollection services, IConfiguration configuration)
    {
        ArgumentNullException.ThrowIfNull(services);
        ArgumentNullException.ThrowIfNull(configuration);

        //// Register infrastructure services here

        services.AddDatabaseSettings(configuration);

        services.AddDbContext<EnterpriseBankingDbContext>((sp, options) =>
        {
            var settings = sp
                .GetRequiredService<IOptions<DatabaseSettings>>()
                .Value;

            options.UseSqlServer(settings.ConnectionString);
        });
        return services;

    }
}

