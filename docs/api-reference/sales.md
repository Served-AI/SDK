# Sales

`client.Sales`

| Method | What it does |
|--------|--------------|
| `GetPipelinesAsync(workspaceId)` | Gets all pipelines for a workspace. |
| `GetPipelineAsync(id)` | Gets a pipeline by ID. |
| `CreatePipelineAsync(request)` | Creates a new pipeline. |
| `UpdatePipelineAsync(id, request)` | Updates a pipeline. |
| `DeletePipelineAsync(id)` | Deletes a pipeline. |
| `SearchDealsAsync(request)` | Searches for deals. |
| `GetDealAsync(id)` | Gets a deal by ID. |
| `CreateDealAsync(request)` | Creates a new deal. |
| `UpdateDealAsync(id, request)` | Updates a deal. |
| `DeleteDealAsync(id)` | Deletes a deal. |
| `MoveDealAsync(id, stageId)` | Moves a deal to a different stage. |
| `MarkWonAsync(id, request)` | Marks a deal as won. |
| `MarkLostAsync(id, request)` | Marks a deal as lost. |
| `ReopenDealAsync(id)` | Reopens a closed deal. |
| `GetPipelineAnalyticsAsync(pipelineId, fromDate?, toDate?)` | Gets pipeline analytics. |
| `GetForecastAsync(pipelineId, period?)` | Gets sales forecast. |

## Examples

```csharp
var deal = await client.Sales.CreateDealAsync(new CreateDealRequest
{
    Name = "New webshop",
    Value = 120_000,
    Currency = "DKK",
    PipelineId = 1,
    StageId = 2,
    CustomerId = 456,
    ExpectedCloseDate = DateTime.Today.AddMonths(1)
});

await client.Sales.MoveDealAsync(deal.Id, stageId: 3);
```

```csharp
var forecast = await client.Sales.GetForecastAsync(pipelineId: 1, period: "quarter");
```
