# Caching Issues

## Overview

Missing or incorrect caching leads to unnecessary database load and slow responses.

## Missing Cache for Hot Data

### Bad Pattern

```csharp
public async Task<Product> GetProductAsync(int id)
{
    // Always hits database, even for frequently accessed products
    return await _context.Products.FindAsync(id);
}
```

### Good Pattern

```csharp
public async Task<Product> GetProductAsync(int id)
{
    var cacheKey = $"product:{id}";

    if (_cache.TryGetValue(cacheKey, out Product product))
    {
        return product;
    }

    product = await _context.Products.FindAsync(id);

    if (product != null)
    {
        _cache.Set(cacheKey, product, TimeSpan.FromMinutes(10));
    }

    return product;
}
```

## Cache Stampede

### Bad Pattern

```csharp
public async Task<List<Product>> GetPopularProductsAsync()
{
    var cacheKey = "popular-products";

    if (!_cache.TryGetValue(cacheKey, out List<Product> products))
    {
        // All concurrent requests hit database when cache expires
        products = await _context.Products
            .OrderByDescending(p => p.SalesCount)
            .Take(10)
            .ToListAsync();

        _cache.Set(cacheKey, products, TimeSpan.FromMinutes(5));
    }

    return products;
}
```

### Good Pattern

```csharp
public async Task<List<Product>> GetPopularProductsAsync()
{
    var cacheKey = "popular-products";

    return await _cache.GetOrCreateAsync(cacheKey, async entry =>
    {
        entry.AbsoluteExpirationRelativeToNow = TimeSpan.FromMinutes(5);

        // Use lock to prevent stampede
        using (await _asyncLock.LockAsync())
        {
            // Double-check after acquiring lock
            if (_cache.TryGetValue(cacheKey, out List<Product> cached))
            {
                return cached;
            }

            return await _context.Products
                .OrderByDescending(p => p.SalesCount)
                .Take(10)
                .ToListAsync();
        }
    });
}
```

## Incorrect Cache Invalidation

### Bad Pattern

```csharp
public async Task UpdateProductAsync(Product product)
{
    await _context.SaveChangesAsync();
    // Cache not invalidated - stale data served
}
```

### Good Pattern

```csharp
public async Task UpdateProductAsync(Product product)
{
    await _context.SaveChangesAsync();

    // Invalidate specific cache entry
    _cache.Remove($"product:{product.Id}");

    // Also invalidate related caches
    _cache.Remove("popular-products");
    _cache.Remove($"category:{product.CategoryId}:products");
}
```

## Missing Distributed Cache

### Bad Pattern

```csharp
// In-memory cache with multiple instances
services.AddMemoryCache();
// Each instance has different cache state
```

### Good Pattern

```csharp
// Distributed cache for scaled services
services.AddStackExchangeRedisCache(options =>
{
    options.Configuration = configuration["Redis:ConnectionString"];
    options.InstanceName = "MyApp:";
});
```

## Impact

- Excessive database load
- Slow response times
- Inconsistent data across instances
- Poor scalability under load
