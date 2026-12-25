# Appointments

`client.Agreements`

| Method | What it does |
|--------|--------------|
| `GetAllAsync(query?)` | Gets all agreements with optional filtering. |
| `GetAsync(id)` | Gets an agreement by ID. |
| `CreateAsync(request)` | Creates a new agreement. |
| `UpdateAsync(id, request, scope?)` | Updates an existing agreement. |
| `DeleteAsync(id, scope?)` | Deletes an agreement by ID. |
| `GetByCustomerAsync(customerId, take?)` | Gets agreements for a specific customer. |
| `GetByDateRangeAsync(start, end, take?)` | Gets agreements within a date range. |

## Examples

```csharp
var meeting = await client.Agreements.CreateAsync(new CreateAgreementRequest
{
    Title = "Kick-off",
    StartDate = DateTime.Today.AddDays(1).AddHours(10),
    EndDate = DateTime.Today.AddDays(1).AddHours(11),
    CustomerId = 456,
    Location = "Meeting room 1"
});
```

```csharp
var week = await client.Agreements.GetByDateRangeAsync(DateTime.Today, DateTime.Today.AddDays(7));
```
