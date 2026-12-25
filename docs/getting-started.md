# Getting started

## You need

- .NET 10
- A workspace on [Served](https://served.dk)
- An API key: [app.served.dk](https://app.served.dk) > **Settings** > **Developer** > **API keys**

## Install

```bash
dotnet add package Served.SDK
```

## The first calls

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

## Options

| Method | Description |
|--------|-------------|
| `WithApiKey(string)` | An API key, sent as `X-API-Key` |
| `WithToken(string)` | A user's token, sent as `Authorization: Bearer` |
| `WithTenant(string)` | The workspace's slug: the first part of its address, `app.served.dk/{slug}/…` |
| `WithBaseUrl(string)` | Another server; the default is `https://app.served.dk`, or `SERVED_API_URL` |
| `WithTimeout(TimeSpan)` | How long a call may take |
| `WithHttpClient(HttpClient)` | Your own `HttpClient`, with its handlers |
| `WithLogger(ILogger)` | Where the client logs |
| `WithDefaultHeader(string, string)` | A header on every call |
| `WithTracing(…)` | Spans of the calls to Served's APM |

## ASP.NET Core

```csharp
// Program.cs
builder.Services.AddSingleton<IServedClient>(_ => new ServedClientBuilder()
    .WithApiKey(builder.Configuration["Served:ApiKey"]!)
    .WithTenant(builder.Configuration["Served:Tenant"]!)
    .Build());
```

```csharp
public class ProjectService(IServedClient client)
{
    public Task<List<ProjectSummary>> ActiveAsync() =>
        client.Projects.GetAllAsync(new ProjectQueryParams { IsActive = true });
}
```

## Errors

An answer that isn't a success is a `ServedApiException` with the status code and what the API said.

```csharp
try
{
    var project = await client.Projects.GetAsync(123);
}
catch (ServedApiException ex) when (ex.StatusCode == 404)
{
    Console.WriteLine("No such project");
}
catch (ServedApiException ex)
{
    Console.WriteLine($"{ex.StatusCode}: {ex.ResponseContent}");
}
```

## Next

- [Authentication](./authentication.md)
- [API reference](./api-reference/)
- [Examples](./examples/basic-usage.md)
