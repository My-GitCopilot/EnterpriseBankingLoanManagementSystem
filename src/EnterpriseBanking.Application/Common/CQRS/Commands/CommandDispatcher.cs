using Microsoft.Extensions.DependencyInjection;

namespace EnterpriseBanking.Application.Common.CQRS.Commands;
/// <summary>
/// A dispatcher for handling commands in a CQRS (Command Query Responsibility Segregation) pattern.
/// </summary>
/// <param name="serviceProvider"></param>
public sealed class CommandDispatcher(IServiceProvider serviceProvider) : ICommandDispatcher
{
    public async Task<TResult> DispatchAsync<TCommand, TResult>(
        TCommand command,
        CancellationToken cancellationToken = default)
        where TCommand : ICommand<TResult>
    {
        ArgumentNullException.ThrowIfNull(command);

        var handler =
            serviceProvider.GetRequiredService<ICommandHandler<TCommand, TResult>>();

        return await handler.HandleAsync(command, cancellationToken);
    }
}