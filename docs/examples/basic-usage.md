# Examples

## A customer, a project and its tasks

```csharp
var customer = await client.Customers.CreateAsync(new CreateCustomerRequest { Name = "Nordic Bikes ApS", Email = "hello@example.com" });

var project = await client.Projects.CreateAsync(new CreateProjectRequest
{
    Name = "Webshop",
    CustomerId = customer.Id,
    StartDate = DateTime.Today,
    EndDate = DateTime.Today.AddMonths(6)
});

string[] steps = ["Requirements", "Design", "Build", "Test"];
await client.Tasks.CreateBulkAsync(new BulkCreateTasksRequest
{
    Tasks = steps.Select(name => new CreateTaskRequest { ProjectId = project.Id, Name = name }).ToList()
});
```

## The hours of a week, by project

```csharp
var monday = DateTime.Today.AddDays(-(((int)DateTime.Today.DayOfWeek + 6) % 7));
var entries = await client.TimeRegistrations.GetByDateRangeAsync(monday, monday.AddDays(6), take: 500);

foreach (var project in entries.GroupBy(e => e.ProjectName).OrderByDescending(g => g.Sum(e => e.Hours)))
    Console.WriteLine($"{project.Key}: {project.Sum(e => e.Hours):0.##} h, {project.Where(e => e.Billable).Sum(e => e.Hours):0.##} billable");
```

## How far a project is

```csharp
var project = await client.Projects.GetAsync(123);
var tasks = await client.Tasks.GetByProjectAsync(project.Id);

Console.WriteLine($"{tasks.Count(t => t.IsCompleted)} of {tasks.Count} tasks done, {project.RegHours} of {project.ProjectBudgetHours} hours used");
```

## Wait and try again when there are too many calls

```csharp
static async Task<T> WithPatienceAsync<T>(Func<Task<T>> call)
{
    for (var attempt = 1; ; attempt++)
    {
        try { return await call(); }
        catch (ServedApiException ex) when (ex.StatusCode == 429 && attempt < 4)
        {
            await Task.Delay(TimeSpan.FromSeconds(5 * attempt));
        }
    }
}

var projects = await WithPatienceAsync(() => client.Projects.GetAllAsync());
```
