# Customers

`client.Customers`

| Method | What it does |
|--------|--------------|
| `GetAllAsync(query?)` | Gets all customers with optional filtering and pagination. |
| `GetAsync(id)` | Gets a customer by ID. |
| `CreateAsync(request)` | Creates a new customer. |
| `UpdateAsync(id, request)` | Updates an existing customer. |
| `DeleteAsync(id)` | Deletes a customer by ID. |
| `CreateBulkAsync(request)` | Creates multiple customers in a single operation. |
| `UpdateBulkAsync(request)` | Updates multiple customers in a single operation. |
| `DeleteBulkAsync(request)` | Deletes multiple customers in a single operation. |
| `GetRangeAsync(ids)` | Gets multiple customers by their IDs. |
| `SearchAsync(searchTerm, take?)` | Searches customers by name or email. |

## Examples

```csharp
var customer = await client.Customers.CreateAsync(new CreateCustomerRequest
{
    Name = "Nordic Bikes ApS",
    Email = "hello@example.com",
    VatNumber = "12345678",
    Address = "Havnegade 1",
    PostalCode = "1058",
    City = "København K"
});
```

```csharp
await client.Customers.UpdateAsync(123, new UpdateCustomerRequest { Phone = "+45 12 34 56 78" });
```

```csharp
var found = await client.Customers.SearchAsync("bikes", take: 10);
var projects = await client.Projects.GetAllAsync(new ProjectQueryParams { CustomerId = found[0].Id });
```
