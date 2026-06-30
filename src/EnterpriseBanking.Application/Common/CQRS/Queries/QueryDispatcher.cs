using Microsoft.Extensions.DependencyInjection;

namespace EnterpriseBanking.Application.Common.CQRS.Queries;
/// <summary>
/// A dispatcher for handling queries in a CQRS (Command Query Responsibility Segregation) pattern.
/// </summary>
/// <param name="serviceProvider"></param>
public sealed class QueryDispatcher(
    IServiceProvider serviceProvider)
    : IQueryDispatcher
{

    public async Task<TResult> DispatchAsync<TQuery, TResult>(
        TQuery query,
        CancellationToken cancellationToken = default)
        where TQuery : IQuery<TResult>
    {
        ArgumentNullException.ThrowIfNull(query);

        var handler =
            serviceProvider.GetRequiredService<IQueryHandler<TQuery, TResult>>();

        return await handler.HandleAsync(query, cancellationToken);
    }
}
