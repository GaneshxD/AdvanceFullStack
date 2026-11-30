# Quick Reference - Tasks REST API

## 🚀 Setup Commands
```bash
php artisan install:api      # Enable API support
php artisan migrate           # Create tasks table
php artisan optimize:clear    # Clear cache
php artisan route:list --path=api  # Verify routes
php artisan serve             # Start server
```

## 📋 API Endpoints

| Method | Endpoint | Description | Status |
|--------|----------|-------------|--------|
| GET | `/api/tasks` | List all tasks | 200 |
| POST | `/api/tasks` | Create task | 201 |
| GET | `/api/tasks/{id}` | Show task | 200/404 |
| PUT | `/api/tasks/{id}` | Update (full) | 200 |
| PATCH | `/api/tasks/{id}` | Update (partial) | 200 |
| DELETE | `/api/tasks/{id}` | Delete task | 204 |

## 🧪 Quick Test (cURL)

**List all:**
```bash
curl http://localhost:8000/api/tasks -H "Accept: application/json"
```

**Create:**
```bash
curl -X POST http://localhost:8000/api/tasks \
  -H "Accept: application/json" \
  -H "Content-Type: application/json" \
  -d '{"title":"My Task","status":"pending"}'
```

**Show:**
```bash
curl http://localhost:8000/api/tasks/1 -H "Accept: application/json"
```

**Update (PATCH):**
```bash
curl -X PATCH http://localhost:8000/api/tasks/1 \
  -H "Accept: application/json" \
  -H "Content-Type: application/json" \
  -d '{"status":"completed"}'
```

**Delete:**
```bash
curl -X DELETE http://localhost:8000/api/tasks/1 -H "Accept: application/json"
```

## 🧪 Quick Test (PowerShell)

**List all:**
```powershell
Invoke-RestMethod -Uri "http://localhost:8000/api/tasks" `
  -Headers @{"Accept"="application/json"}
```

**Create:**
```powershell
$body = @{title="My Task"; status="pending"} | ConvertTo-Json
Invoke-RestMethod -Uri "http://localhost:8000/api/tasks" `
  -Method Post -Headers @{"Accept"="application/json"; "Content-Type"="application/json"} `
  -Body $body
```

**Show:**
```powershell
Invoke-RestMethod -Uri "http://localhost:8000/api/tasks/1" `
  -Headers @{"Accept"="application/json"}
```

**Update:**
```powershell
$body = @{status="completed"} | ConvertTo-Json
Invoke-RestMethod -Uri "http://localhost:8000/api/tasks/1" `
  -Method Patch -Headers @{"Accept"="application/json"; "Content-Type"="application/json"} `
  -Body $body
```

**Delete:**
```powershell
Invoke-RestMethod -Uri "http://localhost:8000/api/tasks/1" `
  -Method Delete -Headers @{"Accept"="application/json"}
```

## 📦 Task Fields

| Field | Type | Required | Values |
|-------|------|----------|--------|
| title | string | Yes | Max 255 chars |
| description | string | No | Any text |
| status | enum | Yes | pending, in_progress, completed |
| due_date | date | No | YYYY-MM-DD |

## ✅ Validation Rules

**Create (POST):**
- title: required, string, max:255
- description: nullable, string
- status: required, in:pending,in_progress,completed
- due_date: nullable, date

**Update (PUT/PATCH):**
- Same rules with "sometimes" prefix (allows partial updates)

## 📄 Response Example

```json
{
  "data": {
    "id": 1,
    "title": "Complete Tutorial",
    "description": "Finish REST API",
    "status": "in_progress",
    "completed": false,
    "due_date": "2024-12-31",
    "created_at": "2024-11-29T10:00:00.000000Z",
    "updated_at": "2024-11-29T10:00:00.000000Z"
  }
}
```

## ⚠️ Common Issues

**HTML instead of JSON?**
→ Add header: `Accept: application/json`

**Routes not found?**
→ Run: `php artisan route:clear`

**Validation not working?**
→ Check Form Requests don't have `authorize()` returning false

**404 not returning JSON?**
→ Check `bootstrap/app.php` has `shouldRenderJsonWhen()`

## 🎯 Test Scripts

**Bash/Linux/Mac:**
```bash
bash test-api.sh
```

**Windows PowerShell:**
```powershell
.\test-api.ps1
```

## 📚 Documentation Files

- `WEEK3_SETUP.md` - Full setup instructions
- `API_RESPONSES.md` - Detailed response examples
- `CURL_COMMANDS.md` - All cURL commands
- `INSTALLATION_COMMANDS.md` - Step-by-step install
- `QUICK_REFERENCE.md` - This file

## 🧪 Postman

Import collection: `postman/Tasks-API.postman_collection.json`

Contains 8 pre-configured requests testing all scenarios.
