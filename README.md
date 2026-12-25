# Served.SDK

The official .NET SDK for [Served](https://served.dk).

[![NuGet](https://img.shields.io/nuget/v/Served.SDK.svg)](https://www.nuget.org/packages/Served.SDK)
[![.NET](https://img.shields.io/badge/.NET-10.0-512BD4)](https://dotnet.microsoft.com/)
[![License: NON-AI-MIT](https://img.shields.io/badge/License-NON--AI--MIT-red.svg)](./LICENSE)

## Installation

```bash
dotnet add package Served.SDK
```

## Quick start

```csharp
using Served.SDK.Client;
using Served.SDK.Models.Projects;
using Served.SDK.Models.Tasks;
using Served.SDK.Models.TimeRegistration;

var client = new ServedClientBuilder()
    .WithApiKey(Environment.GetEnvironmentVariable("SERVED_API_KEY")!)
    .WithTenant("your-workspace")
    .Build();

// Projects
var projects = await client.Projects.GetAllAsync();

// A task in the first one
var task = await client.Tasks.CreateAsync(new CreateTaskRequest
{
    ProjectId = projects[0].Id,
    Name = "My task"
});

// Two and a half hours on it
await client.TimeRegistrations.CreateAsync(new CreateTimeRegistrationRequest
{
    TaskId = task.Id,
    Date = DateTime.Today,
    Hours = 2.5,
    Description = "Working on it"
});
```

## Documentation

| Guide | Description |
|-------|-------------|
| [Getting started](./docs/getting-started.md) | Installation, options, ASP.NET Core and errors |
| [Authentication](./docs/authentication.md) | API keys, tokens and workspaces |
| [API reference](./docs/api-reference/) | The clients and their methods |
| [Examples](./docs/examples/basic-usage.md) | Common use cases |

## Your API key

1. Log in to [app.served.dk](https://app.served.dk)
2. Go to **Settings** > **Developer** > **API keys**
3. Create a key with the scopes your program needs
4. Copy it at once, and keep it out of source control

## Support

| Resource | Link |
|----------|------|
| **Guide on served.dk** | [served.dk/developer/sdk](https://served.dk/developer/sdk) |
| **Issues** | [github.com/Served-AI/SDK/issues](https://github.com/Served-AI/SDK/issues) |
| **Discord** | [discord.gg/dZrd5ktHk4](https://discord.gg/dZrd5ktHk4) |

## License

This documentation is licensed under [NON-AI-MIT](./LICENSE). The SDK itself is on [NuGet](https://www.nuget.org/packages/Served.SDK) under MIT.

> **Notice:** This repository holds the documentation only. AI training on this content is prohibited under the license terms.
