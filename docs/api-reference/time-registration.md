# Time

`client.TimeRegistrations`

| Method | What it does |
|--------|--------------|
| `GetAllAsync(query?)` | Gets all time registrations with optional filtering. |
| `GetAsync(id)` | Gets a time registration by ID. |
| `CreateAsync(request)` | Creates a new time registration. |
| `UpdateAsync(id, request)` | Updates an existing time registration. |
| `DeleteAsync(id)` | Deletes a time registration by ID. |
| `GetByDateRangeAsync(start, end, take?)` | Gets time registrations for a date range. |
| `GetByProjectAsync(projectId, take?)` | Gets time registrations for a specific project. |
| `GetByTaskAsync(taskId, take?)` | Gets time registrations for a specific task. |
| `GetTimesheetAsync(filter)` | Gets timesheet data for a period. |
| `GetTimesheetSummaryAsync(filter)` | Gets timesheet summary. |
| `SubmitWeekAsync(request)` | Submits a week for approval. |
| `GetActiveStopWatchAsync()` | Gets the active stopwatch. |
| `StartStopWatchAsync(taskId)` | Starts a stopwatch for a task. |
| `StopStopWatchAsync(stopWatchId)` | Stops a running stopwatch. |
| `GetSuggestionsAsync(startDate, endDate, includeCalendar?, minConfidence?)` | Gets suggested time entries for the current user in a period (weekdays only). |
| `AcceptSuggestionAsync(suggestion)` | Accepts a suggestion: creates a time registration from it. |
| `RejectSuggestionAsync(suggestion)` | Rejects a suggestion: the same source + project + task is not suggested to the user again. |
| `GetPatternsAsync(lookbackDays?)` | Gets the user's recurring time registration patterns. |

## Examples

```csharp
var entry = await client.TimeRegistrations.CreateAsync(new CreateTimeRegistrationRequest
{
    TaskId = 456,
    Date = DateTime.Today,
    Hours = 2.5,
    Description = "Validation on the login page",
    Billable = true
});
```

```csharp
await client.TimeRegistrations.UpdateAsync(789, new UpdateTimeRegistrationRequest { Hours = 3 });
```

```csharp
var january = await client.TimeRegistrations.GetByDateRangeAsync(new DateTime(2027, 1, 1), new DateTime(2027, 1, 31), take: 200);

foreach (var project in january.GroupBy(e => e.ProjectName))
    Console.WriteLine($"{project.Key}: {project.Sum(e => e.Hours)} h");
```
