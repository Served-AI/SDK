# Authentication

## API key

For servers, jobs and integrations.

1. Log in to [app.served.dk](https://app.served.dk)
2. Go to **Settings** > **Developer** > **API keys**
3. Create a key with the scopes your program needs, and copy it at once

```csharp
var client = new ServedClientBuilder()
    .WithApiKey(Environment.GetEnvironmentVariable("SERVED_API_KEY")!)
    .WithTenant("your-workspace")
    .Build();
```

Keys are made and closed from code too:

```csharp
var scopes = await client.ApiKeys.GetScopesAsync();      // the scopes there are
var keys = await client.ApiKeys.ListAsync();
await client.ApiKeys.DeactivateAsync(keys[0].Id);
```

## Token

When your program already has a user's token, it acts as that user.

```csharp
var client = new ServedClientBuilder()
    .WithToken(token)
    .WithTenant("your-workspace")
    .Build();
```

## Several workspaces

A client works in one workspace. Make one for each:

```csharp
IServedClient For(string workspace) => new ServedClientBuilder()
    .WithApiKey(apiKeys[workspace])
    .WithTenant(workspace)
    .Build();

var projects = await For("another-workspace").Projects.GetAllAsync();
```

## Keep it safe

- Never put a key in source control or in code that runs in a browser or an app
- Give a key only the scopes it needs
- Close a key you no longer use, or that others may have seen, at once

## When it doesn't work

| Answer | What to look at |
|--------|-----------------|
| **401** | The key or token is wrong, closed or expired |
| **403** | The key lacks a scope, or the user lacks a permission |
| **404** | The thing isn't there, or it is in another workspace: look at `WithTenant` |
| **429** | Too many calls in a short time: wait, and try again |
