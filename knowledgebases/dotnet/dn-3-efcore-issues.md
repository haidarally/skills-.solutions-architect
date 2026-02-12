# Entity Framework Core Issues

## Overview

EF Core misuse leads to performance problems, unnecessary database load, and subtle bugs.

## N+1 Query Pattern

### Bad Pattern

```csharp
// Executes N+1 queries - one for orders, one for each customer
var orders = await _context.Orders.ToListAsync();
foreach (var order in orders)
{
    Console.WriteLine(order.Customer.Name); // Lazy load each time
}
```

### Good Pattern

```csharp
// Single query with join
var orders = await _context.Orders
    .Include(o => o.Customer)
    .ToListAsync();

// Or use projection to get only needed data
var orderSummaries = await _context.Orders
    .Select(o => new { o.Id, CustomerName = o.Customer.Name })
    .ToListAsync();
```

## Missing AsNoTracking

### Bad Pattern

```csharp
// Tracking overhead for read-only data
public async Task<List<Product>> GetProductsForDisplayAsync()
{
    return await _context.Products.ToListAsync();
}
```

### Good Pattern

```csharp
public async Task<List<Product>> GetProductsForDisplayAsync()
{
    return await _context.Products
        .AsNoTracking()
        .ToListAsync();
}
```

## Incorrect DbContext Lifetime

### Bad Pattern

```csharp
// Singleton DbContext - not thread safe, stale data
services.AddSingleton<MyDbContext>();

// Or storing context in a field in singleton
public class DataService
{
    private readonly MyDbContext _context; // Captured!
}
```

### Good Pattern

```csharp
// Scoped is correct for web apps
services.AddDbContext<MyDbContext>(options =>
    options.UseSqlServer(connectionString));

// Or use factory for non-HTTP scenarios
services.AddDbContextFactory<MyDbContext>();
```

## Missing Split Queries

### Bad Pattern

```csharp
// Cartesian explosion with multiple collections
var customers = await _context.Customers
    .Include(c => c.Orders)
    .Include(c => c.Addresses)
    .Include(c => c.Reviews)
    .ToListAsync();
```

### Good Pattern

```csharp
var customers = await _context.Customers
    .Include(c => c.Orders)
    .Include(c => c.Addresses)
    .Include(c => c.Reviews)
    .AsSplitQuery()
    .ToListAsync();
```

## Global Query Filters Bypass

### Bad Pattern

```csharp
// Accidentally bypassing soft delete filter
var allUsers = await _context.Users
    .IgnoreQueryFilters()
    .ToListAsync();
```

### Good Pattern

```csharp
// Only bypass when explicitly needed for admin
public async Task<List<User>> GetAllUsersIncludingDeletedAsync()
{
    // Document why filter is bypassed
    return await _context.Users
        .IgnoreQueryFilters()
        .ToListAsync();
}
```

## Impact

- Database performance degradation
- Excessive memory usage from tracking
- Slow queries from cartesian products
- Connection pool exhaustion
