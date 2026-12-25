# Tasks

`client.Tasks`

| Method | What it does |
|--------|--------------|
| `GetAllAsync(query?)` | Gets all tasks with optional filtering and pagination. |
| `GetAsync(id)` | Gets a task by ID. |
| `CreateAsync(request)` | Creates a new task. |
| `UpdateAsync(id, request)` | Updates an existing task. |
| `DeleteAsync(id)` | Deletes a task by ID. |
| `UpdateStatusAsync(id, request)` | Updates task status only. |
| `CreateBulkAsync(request)` | Creates multiple tasks in a single operation. |
| `UpdateBulkAsync(request)` | Updates multiple tasks in a single operation. |
| `DeleteBulkAsync(request)` | Deletes multiple tasks in a single operation. |
| `UpdateStatusBulkAsync(request)` | Updates status for multiple tasks. |
| `GetKeysAsync(query)` | Gets task IDs matching the specified query parameters. |
| `GetRangeAsync(ids)` | Gets multiple tasks by their IDs. |
| `GetByProjectAsync(projectId, includeCompleted?)` | Gets all tasks of a specific project (every page). |
| `GetByAssigneeAsync(employeeId, includeCompleted?)` | Gets all tasks assigned to a user (every page). |
| `GetSubTasksAsync(parentTaskId)` | Gets the direct sub-tasks of a parent task. |
| `SearchAsync(searchTerm, take?)` | Searches tasks by name or description. |
| `GetGroupingAsync(request)` | Gets tasks grouped by a specified field (e.g., taskStateId, assignedTo, projectId). Returns a hierarchical structure with parent references for building tree views. |

`Status` is a `TaskStatus`: `New`, `InProgress`, `Completed`, `OnHold` or `Cancelled`. `Priority` is a `TaskPriority`, from `VeryLow` to `Critical`.

## Examples

```csharp
var open = await client.Tasks.GetAllAsync(new TaskQueryParams
{
    ProjectId = 123,
    AssignedTo = 789,
    IncludeCompleted = false
});
```

```csharp
var task = await client.Tasks.CreateAsync(new CreateTaskRequest
{
    ProjectId = 123,
    Name = "Build the login page",
    AssignedTo = 789,
    Priority = TaskPriority.High,
    EstimatedHours = 8,
    DueDate = DateTime.Today.AddDays(7)
});
```

A subtask has its parent's id:

```csharp
await client.Tasks.CreateAsync(new CreateTaskRequest { ProjectId = 123, ParentTaskId = 456, Name = "Check the wording" });
```

```csharp
await client.Tasks.UpdateStatusAsync(456, new UpdateTaskStatusRequest { Status = TaskStatus.Completed });

// or several at once
await client.Tasks.UpdateStatusBulkAsync(new BulkUpdateTaskStatusRequest { Ids = [456, 457], Status = TaskStatus.Completed });
```
