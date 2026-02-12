# Dependency Injection Issues

## Overview

Incorrect DI configuration leads to memory leaks, stale data, and hard-to-debug issues.

## Captive Dependencies

### Bad Pattern

```csharp
// Scoped service captured by singleton - data becomes stale
services.AddSingleton<ISingletonService, SingletonService>();
services.AddScoped<IScopedService, ScopedService>();

public class SingletonService : ISingletonService
{
    private readonly IScopedService _scopedService; // WRONG: captured

    public SingletonService(IScopedService scopedService)
    {
        _scopedService = scopedService;
    }
}
```

### Good Pattern

```csharp
// Use IServiceScopeFactory to create scopes when needed
public class SingletonService : ISingletonService
{
    private readonly IServiceScopeFactory _scopeFactory;

    public SingletonService(IServiceScopeFactory scopeFactory)
    {
        _scopeFactory = scopeFactory;
    }

    public async Task DoWorkAsync()
    {
        using var scope = _scopeFactory.CreateScope();
        var scopedService = scope.ServiceProvider.GetRequiredService<IScopedService>();
        await scopedService.ProcessAsync();
    }
}
```

## Service Locator Anti-pattern

### Bad Pattern

```csharp
public class OrderService
{
    private readonly IServiceProvider _serviceProvider;

    public OrderService(IServiceProvider serviceProvider)
    {
        _serviceProvider = serviceProvider;
    }

    public void Process()
    {
        // Hidden dependency - hard to test and understand
        var repo = _serviceProvider.GetRequiredService<IOrderRepository>();
        repo.Save(order);
    }
}
```

### Good Pattern

```csharp
public class OrderService
{
    private readonly IOrderRepository _repository;

    public OrderService(IOrderRepository repository)
    {
        _repository = repository;
    }

    public void Process()
    {
        _repository.Save(order);
    }
}
```

## Constructor Over-injection

### Bad Pattern

```csharp
public class UserController
{
    public UserController(
        IUserService userService,
        IEmailService emailService,
        ILoggingService loggingService,
        IValidationService validationService,
        IAuditService auditService,
        INotificationService notificationService,
        ICacheService cacheService,
        IConfigService configService)
    {
        // Too many dependencies - SRP violation
    }
}
```

### Good Pattern

```csharp
// Split into focused classes
public class UserController
{
    private readonly IUserService _userService;

    public UserController(IUserService userService)
    {
        _userService = userService;
    }
}

// UserService handles orchestration internally
public class UserService : IUserService
{
    public UserService(
        IUserRepository repository,
        IUserNotifier notifier)
    {
        // Focused dependencies
    }
}
```

## Impact

- Memory leaks from captured scoped services
- Stale data served to users
- Hard to test due to hidden dependencies
- Difficult to understand code flow
