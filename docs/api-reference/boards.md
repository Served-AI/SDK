# Boards and sheets

`client.Boards`

| Method | What it does |
|--------|--------------|
| `GetBoardsAsync()` | Gets all boards for the tenant. |
| `GetBoardAsync(id)` | Gets a board by ID. |
| `GetBoardKeysAsync()` | Gets board keys for the tenant. |
| `CreateBoardAsync(board)` | Creates a new board. |
| `UpdateBoardAsync(board)` | Updates a board. |
| `DeleteBoardAsync(id)` | Deletes a board. |
| `GetSheetsAsync()` | Gets all sheets for the tenant. |
| `GetSheetAsync(id)` | Gets a sheet by ID. |
| `GetSheetByClaimIdAsync(claimId)` | Gets a sheet by claim ID. |
| `CreateSheetAsync(request)` | Creates a new sheet. |
| `UpdateSheetAsync(request)` | Updates a sheet. |
| `DeleteSheetAsync(id)` | Deletes a sheet. |
| `GetColumnsAsync(sheetId)` | Gets columns for a sheet. |
| `AddColumnAsync(sheetId, column)` | Adds a column to a sheet. |
| `DeleteColumnAsync(columnId)` | Deletes a column. |
| `ReorderColumnsAsync(sheetId, columnIds)` | Reorders columns in a sheet. |
| `GetRowsAsync(sheetId, skip?, take?)` | Gets rows for a sheet. |
| `AddRowAsync(request)` | Adds a row to a sheet. |
| `DeleteRowAsync(rowId, sheetId?)` | Deletes a row. |
| `ReorderRowsAsync(sheetId, rowIds)` | Reorders rows in a sheet. |
| `GetCellAsync(rowId, columnId)` | Gets a cell value. |
| `GetCellsForRowAsync(rowId)` | Gets all cells for a row. |
| `GetCellsForColumnAsync(columnId)` | Gets all cells for a column. |
| `SetCellValueAsync(rowId, columnId, value)` | Sets a cell value. |
| `GetViewsAsync(sheetId)` | Gets views for a sheet. |
| `AddViewAsync(request)` | Adds a view to a sheet. |
| `DeleteViewAsync(viewId)` | Deletes a view. |

## Example

```csharp
foreach (var sheet in await client.Boards.GetSheetsAsync())
{
    var rows = await client.Boards.GetRowsAsync(sheet.Id, take: 100);
    Console.WriteLine($"{sheet.Title}: {rows.Count} rows");
}
```
