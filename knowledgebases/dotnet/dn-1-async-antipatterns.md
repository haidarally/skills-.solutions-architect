# Async/Await Anti-patterns

## Overview

Incorrect async/await usage leads to deadlocks, thread pool starvation, and poor performance.

## Sync Over Async

### Bad Pattern

```csharp
public User GetUser(int id)
{
    // Blocks the thread waiting for async operation
    return _repository.GetUserAsync(id).Result;
}

public void ProcessData()
{
    // Also blocks - can cause deadlock in ASP.NET
    var data = _service.GetDataAsync().GetAwaiter().GetResult();
}
```

### Good Pattern

```csharp
public async Task<User> GetUserAsync(int id)
{
    return await _repository.GetUserAsync(id);
}

public async Task ProcessDataAsync()
{
    var data = await _service.GetDataAsync();
}
```

## Async Void

### Bad Pattern

```csharp
// Exceptions cannot be caught
public async void ProcessOrder(Order order)
{
    await _repository.SaveAsync(order);
    await _emailService.SendConfirmationAsync(order);
}
```

### Good Pattern

```csharp
public async Task ProcessOrderAsync(Order order)
{
    await _repository.SaveAsync(order);
    await _emailService.SendConfirmationAsync(order);
}
```

## Missing ConfigureAwait in Libraries

### Bad Pattern (in library code)

```csharp
public async Task<Data> GetDataAsync()
{
    // May cause deadlock if called from UI thread
    var result = await _httpClient.GetAsync(url);
    return await result.Content.ReadAsAsync<Data>();
}
```

### Good Pattern (in library code)

```csharp
public async Task<Data> GetDataAsync()
{
    var result = await _httpClient.GetAsync(url).ConfigureAwait(false);
    return await result.Content.ReadAsAsync<Data>().ConfigureAwait(false);
}
```

## Unnecessary Async

### Bad Pattern

```csharp
public async Task<int> GetCountAsync()
{
    // Unnecessary state machine for simple return
    return await Task.FromResult(_items.Count);
}
```

### Good Pattern

```csharp
public Task<int> GetCountAsync()
{
    return Task.FromResult(_items.Count);
}

// Or just make it sync if no async operations
public int GetCount() => _items.Count;
```

## Impact

- Thread pool starvation under load
- Deadlocks in synchronization contexts
- Unhandled exceptions with async void
- Poor scalability
