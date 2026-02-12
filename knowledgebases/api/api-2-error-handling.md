# API Error Handling Issues

## Overview

Poor error handling leads to confused API consumers and debugging difficulties.

## Inconsistent Error Format

### Bad Pattern

```json
// Endpoint A returns:
{ "error": "User not found" }

// Endpoint B returns:
{ "message": "Invalid request", "code": 400 }

// Endpoint C returns:
{ "errors": [{ "field": "email", "msg": "required" }] }
```

### Good Pattern (RFC 7807 Problem Details)

```json
{
  "type": "https://api.example.com/errors/user-not-found",
  "title": "User Not Found",
  "status": 404,
  "detail": "No user exists with ID 12345",
  "instance": "/users/12345",
  "traceId": "00-abc123-def456-00"
}
```

```csharp
// ASP.NET Core implementation
builder.Services.AddProblemDetails(options =>
{
    options.CustomizeProblemDetails = ctx =>
    {
        ctx.ProblemDetails.Extensions["traceId"] =
            ctx.HttpContext.TraceIdentifier;
    };
});
```

## Leaking Internal Details

### Bad Pattern

```json
{
  "error": "SqlException: Invalid column name 'Usrename'",
  "stackTrace": "at System.Data.SqlClient...",
  "connectionString": "Server=prod-db;..."
}
```

### Good Pattern

```json
{
  "type": "https://api.example.com/errors/internal-error",
  "title": "Internal Server Error",
  "status": 500,
  "detail": "An unexpected error occurred. Please try again.",
  "traceId": "00-abc123-def456-00"
}
```

```csharp
// Log details internally, return safe response
app.UseExceptionHandler(errorApp =>
{
    errorApp.Run(async context =>
    {
        var exception = context.Features.Get<IExceptionHandlerFeature>()?.Error;
        _logger.LogError(exception, "Unhandled exception");

        context.Response.StatusCode = 500;
        await context.Response.WriteAsJsonAsync(new ProblemDetails
        {
            Status = 500,
            Title = "Internal Server Error",
            Detail = "An unexpected error occurred."
        });
    });
});
```

## Missing Validation Error Details

### Bad Pattern

```json
{
  "error": "Validation failed"
}
```

### Good Pattern

```json
{
  "type": "https://api.example.com/errors/validation",
  "title": "Validation Error",
  "status": 400,
  "errors": {
    "email": ["Email is required", "Must be a valid email format"],
    "age": ["Must be between 0 and 150"]
  }
}
```

## Impact

- Difficult for consumers to handle errors programmatically
- Potential information exposure
- Poor developer experience
- Inconsistent client error handling code
