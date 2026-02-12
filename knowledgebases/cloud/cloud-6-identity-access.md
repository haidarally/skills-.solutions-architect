# Identity and Access Issues

## Overview

Poor identity management leads to credentials exposure and access control problems.

## Missing Managed Identity

### Bad Pattern

```json
// appsettings.json with connection string
{
  "ConnectionStrings": {
    "Database": "Server=myserver.database.windows.net;Database=mydb;User Id=admin;Password=SuperSecret123!"
  }
}
```

```csharp
// Hardcoded credentials
var credential = new ClientSecretCredential(
    tenantId,
    clientId,
    "hardcoded-secret-value");
```

### Good Pattern

```bicep
// Enable system-assigned managed identity
resource appService 'Microsoft.Web/sites@2022-03-01' = {
  name: appServiceName
  identity: {
    type: 'SystemAssigned'
  }
}

// Grant SQL access to managed identity
resource sqlRoleAssignment 'Microsoft.Sql/servers/databases/providers/roleAssignments@2022-04-01' = {
  name: guid(sqlDatabase.id, appService.id)
  properties: {
    roleDefinitionId: contributorRoleId
    principalId: appService.identity.principalId
  }
}
```

```csharp
// Use DefaultAzureCredential
var credential = new DefaultAzureCredential();
var client = new SecretClient(vaultUri, credential);

// SQL with managed identity
var connectionString = "Server=myserver.database.windows.net;Database=mydb;Authentication=Active Directory Managed Identity";
```

## Overprivileged Service Principal

### Bad Pattern

```bicep
// Subscription-level Owner role
resource roleAssignment 'Microsoft.Authorization/roleAssignments@2022-04-01' = {
  name: guid(subscription().id, principalId)
  properties: {
    roleDefinitionId: subscriptionResourceId('Microsoft.Authorization/roleDefinitions', '8e3af657-a8ff-443c-a75c-2fe8c4bcb635') // Owner
    principalId: servicePrincipalId
    principalType: 'ServicePrincipal'
  }
}
```

### Good Pattern

```bicep
// Scoped, least-privilege role
resource roleAssignment 'Microsoft.Authorization/roleAssignments@2022-04-01' = {
  name: guid(resourceGroup().id, principalId, 'storage-blob-contributor')
  scope: storageAccount
  properties: {
    roleDefinitionId: subscriptionResourceId('Microsoft.Authorization/roleDefinitions', 'ba92f5b4-2d11-453d-a403-e96b0029c9fe') // Storage Blob Data Contributor
    principalId: servicePrincipalId
    principalType: 'ServicePrincipal'
  }
}
```

## Missing RBAC for Resources

### Bad Pattern

```csharp
// Using shared access keys
var storageAccount = CloudStorageAccount.Parse(connectionString);
var blobClient = storageAccount.CreateCloudBlobClient();
```

### Good Pattern

```csharp
// Using Azure AD authentication with RBAC
var credential = new DefaultAzureCredential();
var blobServiceClient = new BlobServiceClient(
    new Uri("https://mystorageaccount.blob.core.windows.net"),
    credential);
```

## Impact

- Credentials can be exposed in source control
- Difficult to rotate secrets
- Overly broad access permissions
- Compliance and audit issues
