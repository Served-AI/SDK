# Projects

`client.Projects`

| Method | What it does |
|--------|--------------|
| `GetAllAsync(query?)` | Gets all projects with optional filtering and pagination. |
| `GetAsync(id)` | Gets a project by ID. |
| `CreateAsync(request)` | Creates a new project. |
| `UpdateAsync(id, request)` | Updates an existing project (partial update via PATCH). |
| `PatchAsync(id, request)` | Partially updates a project (PATCH). Use for move/rename operations where only specific fields need to change. |
| `DeleteAsync(id)` | Deletes a project by ID. |
| `CreateBulkAsync(request)` | Creates multiple projects in a single operation. |
| `UpdateBulkAsync(request)` | Updates multiple projects in a single operation. |
| `DeleteBulkAsync(request)` | Deletes multiple projects in a single operation. |
| `GetKeysAsync(query)` | Gets project IDs matching the specified query parameters. |
| `GetRangeAsync(ids)` | Gets multiple projects by their IDs. |
| `GetSubProjectsAsync(parentId)` | Gets sub-projects for a parent project. |
| `SearchAsync(searchTerm, take?)` | Searches projects by name or description. |
| `GetGroupingAsync(request)` | Gets projects grouped by a specified field (e.g., projectStatusId, customerId, projectTypeId). Returns a hierarchical structure with parent references for building tree views. |

## Examples

```csharp
var active = await client.Projects.GetAllAsync(new ProjectQueryParams
{
    IsActive = true,
    CustomerId = 456,
    Take = 50
});
```

```csharp
var project = await client.Projects.CreateAsync(new CreateProjectRequest
{
    Name = "Website redesign",
    Description = "A new website from the ground up",
    CustomerId = 456,
    StartDate = DateTime.Today,
    EndDate = DateTime.Today.AddMonths(3)
});
```

Only what is set is changed:

```csharp
await client.Projects.UpdateAsync(123, new UpdateProjectRequest { Name = "Website redesign, phase 2" });
```

```csharp
var project = await client.Projects.GetAsync(123);
Console.WriteLine($"{project.Name}: {project.RegHours} of {project.ProjectBudgetHours} hours used");
```
