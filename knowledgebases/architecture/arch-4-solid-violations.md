# SOLID Principle Violations

## Overview

SOLID violations lead to code that is hard to maintain, test, and extend.

## Single Responsibility Principle (SRP)

### Bad Pattern

```csharp
public class UserService
{
    public void CreateUser(User user) { /* ... */ }
    public void SendWelcomeEmail(User user) { /* ... */ }
    public void GenerateReport(User user) { /* ... */ }
    public void ValidateUserInput(User user) { /* ... */ }
    public void LogUserActivity(User user) { /* ... */ }
}
```

### Good Pattern

```csharp
public class UserService
{
    private readonly IEmailService _emailService;
    private readonly IUserValidator _validator;

    public void CreateUser(User user)
    {
        _validator.Validate(user);
        // Create user logic only
    }
}

public class EmailService : IEmailService
{
    public void SendWelcomeEmail(User user) { /* ... */ }
}
```

## Open/Closed Principle (OCP)

### Bad Pattern

```csharp
public class DiscountCalculator
{
    public decimal Calculate(Order order)
    {
        if (order.CustomerType == "Gold")
            return order.Total * 0.2m;
        else if (order.CustomerType == "Silver")
            return order.Total * 0.1m;
        else
            return 0;
    }
}
```

### Good Pattern

```csharp
public interface IDiscountStrategy
{
    decimal Calculate(Order order);
}

public class GoldDiscount : IDiscountStrategy
{
    public decimal Calculate(Order order) => order.Total * 0.2m;
}

public class DiscountCalculator
{
    private readonly IDiscountStrategy _strategy;

    public decimal Calculate(Order order) => _strategy.Calculate(order);
}
```

## Dependency Inversion Principle (DIP)

### Bad Pattern

```csharp
public class OrderService
{
    private readonly SqlOrderRepository _repository = new SqlOrderRepository();

    public void ProcessOrder(Order order)
    {
        _repository.Save(order);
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

    public void ProcessOrder(Order order)
    {
        _repository.Save(order);
    }
}
```

## Impact

- Hard to test in isolation
- Changes ripple across the codebase
- Difficult to extend functionality
- High coupling between components
