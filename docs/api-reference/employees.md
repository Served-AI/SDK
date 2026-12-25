# People

`client.Employees`

| Method | What it does |
|--------|--------------|
| `GetDetailedAsync(userId)` | Gets detailed employee information by user ID. |
| `ListAsync(search?, limit?)` | Lists employees with optional search and pagination. |

## Example

```csharp
foreach (var person in await client.Employees.ListAsync(search: "jensen", limit: 20))
    Console.WriteLine($"{person.FirstName} {person.LastName}, {person.JobTitle}");
```
