using EnterpriseBanking.Application.Common.CQRS.Commands;
using EnterpriseBanking.Application.Common.CQRS.Queries;
using Microsoft.Extensions.DependencyInjection;

namespace EnterpriseBanking.Application;

    public static class DependencyInjection
    {
        public static IServiceCollection AddApplication(this IServiceCollection services)
        {
        ArgumentNullException.ThrowIfNull(services);
        // Application services
       
        services.AddScoped<ICommandDispatcher, CommandDispatcher>();
        services.AddScoped<IQueryDispatcher, QueryDispatcher>();        
        return services;

        }
    }

