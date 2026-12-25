# Invoices

`client.Finance`

| Method | What it does |
|--------|--------------|
| `GetInvoicesAsync(limit?)` | Gets a list of invoices. |

## Example

```csharp
var invoices = await client.Finance.GetInvoicesAsync(limit: 50);

foreach (var invoice in invoices.Where(i => i.DueDate < DateTime.Today))
    Console.WriteLine($"{invoice.InvoiceNo}, {invoice.InvoiceStatus}: {invoice.Amount:N2}");
```
