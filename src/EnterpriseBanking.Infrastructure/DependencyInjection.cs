
using Microsoft.Extensions.DependencyInjection;

namespace EnterpriseBanking.Infrastructure;

public static class DependencyInjection
{
    public static IServiceCollection AddInfrastructure(this IServiceCollection services)
    {
        ArgumentNullException.ThrowIfNull(services);
        //// Register infrastructure services here
        //services.AddDbContext<AppDbContext>(options =>
        //{
        //    options.UseSqlServer("Server=.;Database=MyAppDb;User=sa;Password=admin@123;Encrypt=True;TrustServerCertificate=True;");
        //    // Configure your DbContext here, e.g., options.UseSqlServer("YourConnectionString");
        //});
        //services.AddScoped<IEmployeeRepository, EmployeeRepository>();
        return services;

    }
}

