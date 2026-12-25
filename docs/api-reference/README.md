# API reference

The most used clients. IntelliSense has the rest, with every field.

| Client | What it is for |
|--------|----------------|
| [`client.Projects`](./projects.md) | Projects |
| [`client.Tasks`](./tasks.md) | Tasks |
| [`client.TimeRegistrations`](./time-registration.md) | Time, timesheets and the stopwatch |
| [`client.Customers`](./customers.md) | Customers |
| [`client.Agreements`](./calendar.md) | Appointments in the calendar |
| [`client.Employees`](./employees.md) | People |
| [`client.Finance`](./finance.md) | Invoices |
| [`client.Sales`](./sales.md) | Pipelines and deals |
| [`client.Boards`](./boards.md) | Boards and sheets |
| [`client.DevOps`](./devops.md) | Repositories, pull requests, runs and clusters |
| `client.ApiKeys` | API keys, see [Authentication](../authentication.md) |
| `client.TestRuns` | Test runs for the TestSuite, see the package's README |

`client.ProjectManagement.Projects` and `.Tasks`, `client.Registration.TimeRegistrations`, `client.Companies.Customers` and `client.Calendar.Agreements`
reach the same things. In versions before 2026.12.102 the last three went to addresses the API doesn't have.

What is marked `[Obsolete]` goes away in a later version; the mark says what to use.

## Many at a time

Projects, tasks and customers can be created, changed and deleted in one call. One that fails doesn't stop the rest.

```csharp
var result = await client.Tasks.CreateBulkAsync(new BulkCreateTasksRequest
{
    Tasks =
    [
        new() { ProjectId = 123, Name = "Design" },
        new() { ProjectId = 123, Name = "Build" }
    ]
});
```

## A page at a time

```csharp
var all = new List<ProjectSummary>();
while (true)
{
    var page = await client.Projects.GetAllAsync(new ProjectQueryParams { Skip = all.Count, Take = 100 });
    all.AddRange(page);
    if (page.Count < 100) break;
}
```

## Errors

An answer that isn't a success is a `ServedApiException`: `StatusCode`, and `ResponseContent` with what the API said. See
[Getting started](../getting-started.md#errors).
