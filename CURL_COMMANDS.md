# cURL Commands for Tasks API Testing

Use these commands to test the Tasks REST API from the command line.

**Base URL:** `http://localhost:8000`

---

## 1. List All Tasks
```bash
curl -X GET http://localhost:8000/api/tasks \
  -H "Accept: application/json" \
  -H "Content-Type: application/json"
```

**Expected:** 200 OK with array of tasks

---

## 2. Create Task (Valid Data)
```bash
curl -X POST http://localhost:8000/api/tasks \
  -H "Accept: application/json" \
  -H "Content-Type: application/json" \
  -d '{
    "title": "Complete Laravel Tutorial",
    "description": "Finish the REST API workshop for Week 3",
    "status": "in_progress",
    "due_date": "2024-12-31"
  }'
```

**Expected:** 201 Created with task resource

---

## 3. Create Task (Invalid Data - Test Validation)
```bash
curl -X POST http://localhost:8000/api/tasks \
  -H "Accept: application/json" \
  -H "Content-Type: application/json" \
  -d '{
    "title": "",
    "status": "invalid_status",
    "due_date": "not-a-date"
  }'
```

**Expected:** 422 Unprocessable Entity with validation errors

---

## 4. Create Task (Minimal Valid Data)
```bash
curl -X POST http://localhost:8000/api/tasks \
  -H "Accept: application/json" \
  -H "Content-Type: application/json" \
  -d '{
    "title": "Quick Task",
    "status": "pending"
  }'
```

**Expected:** 201 Created (description and due_date are optional)

---

## 5. Show Specific Task (ID = 1)
```bash
curl -X GET http://localhost:8000/api/tasks/1 \
  -H "Accept: application/json" \
  -H "Content-Type: application/json"
```

**Expected:** 200 OK with single task

---

## 6. Show Non-Existent Task (Test 404)
```bash
curl -X GET http://localhost:8000/api/tasks/9999 \
  -H "Accept: application/json" \
  -H "Content-Type: application/json"
```

**Expected:** 404 Not Found with JSON error message

---

## 7. Update Task with PUT (Full Replace - ID = 1)
```bash
curl -X PUT http://localhost:8000/api/tasks/1 \
  -H "Accept: application/json" \
  -H "Content-Type: application/json" \
  -d '{
    "title": "Updated Task Title",
    "description": "This task has been updated via PUT",
    "status": "completed",
    "due_date": "2025-01-15"
  }'
```

**Expected:** 200 OK with updated task

---

## 8. Update Task with PATCH (Partial Update - Only Status)
```bash
curl -X PATCH http://localhost:8000/api/tasks/1 \
  -H "Accept: application/json" \
  -H "Content-Type: application/json" \
  -d '{
    "status": "completed"
  }'
```

**Expected:** 200 OK with updated task (only status changed)

---

## 9. Update Task with PATCH (Only Title)
```bash
curl -X PATCH http://localhost:8000/api/tasks/1 \
  -H "Accept: application/json" \
  -H "Content-Type: application/json" \
  -d '{
    "title": "New Title Only"
  }'
```

**Expected:** 200 OK with updated task (only title changed)

---

## 10. Delete Task (ID = 1)
```bash
curl -X DELETE http://localhost:8000/api/tasks/1 \
  -H "Accept: application/json" \
  -H "Content-Type: application/json"
```

**Expected:** 204 No Content (empty response)

---

## 11. Try to Show Deleted Task
```bash
curl -X GET http://localhost:8000/api/tasks/1 \
  -H "Accept: application/json" \
  -H "Content-Type: application/json"
```

**Expected:** 404 Not Found (if task was deleted)

---

## Verbose Mode (See Full Response Details)

Add `-v` flag to see headers and status codes:

```bash
curl -v -X GET http://localhost:8000/api/tasks \
  -H "Accept: application/json" \
  -H "Content-Type: application/json"
```

---

## Pretty Print JSON Response (with jq)

If you have `jq` installed, pipe the output for formatted JSON:

```bash
curl -X GET http://localhost:8000/api/tasks \
  -H "Accept: application/json" \
  -H "Content-Type: application/json" | jq
```

---

## Windows PowerShell Alternative

If using PowerShell on Windows, use `Invoke-RestMethod`:

### List Tasks
```powershell
Invoke-RestMethod -Uri "http://localhost:8000/api/tasks" `
  -Method Get `
  -Headers @{"Accept"="application/json"; "Content-Type"="application/json"}
```

### Create Task
```powershell
$body = @{
    title = "Complete Laravel Tutorial"
    description = "Finish the REST API workshop for Week 3"
    status = "in_progress"
    due_date = "2024-12-31"
} | ConvertTo-Json

Invoke-RestMethod -Uri "http://localhost:8000/api/tasks" `
  -Method Post `
  -Headers @{"Accept"="application/json"; "Content-Type"="application/json"} `
  -Body $body
```

### Show Task
```powershell
Invoke-RestMethod -Uri "http://localhost:8000/api/tasks/1" `
  -Method Get `
  -Headers @{"Accept"="application/json"; "Content-Type"="application/json"}
```

### Update Task (PATCH)
```powershell
$body = @{
    status = "completed"
} | ConvertTo-Json

Invoke-RestMethod -Uri "http://localhost:8000/api/tasks/1" `
  -Method Patch `
  -Headers @{"Accept"="application/json"; "Content-Type"="application/json"} `
  -Body $body
```

### Delete Task
```powershell
Invoke-RestMethod -Uri "http://localhost:8000/api/tasks/1" `
  -Method Delete `
  -Headers @{"Accept"="application/json"; "Content-Type"="application/json"}
```

---

## Complete Test Sequence

Run these commands in order to test the full API workflow:

```bash
# 1. List (should be empty initially)
curl -X GET http://localhost:8000/api/tasks -H "Accept: application/json"

# 2. Create first task
curl -X POST http://localhost:8000/api/tasks \
  -H "Accept: application/json" -H "Content-Type: application/json" \
  -d '{"title":"Setup Project","status":"completed","due_date":"2024-11-20"}'

# 3. Create second task
curl -X POST http://localhost:8000/api/tasks \
  -H "Accept: application/json" -H "Content-Type: application/json" \
  -d '{"title":"Build API","description":"Create REST API","status":"in_progress","due_date":"2024-12-15"}'

# 4. Create third task
curl -X POST http://localhost:8000/api/tasks \
  -H "Accept: application/json" -H "Content-Type: application/json" \
  -d '{"title":"Write Tests","status":"pending","due_date":"2024-12-31"}'

# 5. List all tasks (should show 3 tasks)
curl -X GET http://localhost:8000/api/tasks -H "Accept: application/json"

# 6. Show specific task
curl -X GET http://localhost:8000/api/tasks/2 -H "Accept: application/json"

# 7. Update task status to completed
curl -X PATCH http://localhost:8000/api/tasks/2 \
  -H "Accept: application/json" -H "Content-Type: application/json" \
  -d '{"status":"completed"}'

# 8. Test validation error
curl -X POST http://localhost:8000/api/tasks \
  -H "Accept: application/json" -H "Content-Type: application/json" \
  -d '{"title":"","status":"invalid"}'

# 9. Test 404 error
curl -X GET http://localhost:8000/api/tasks/9999 -H "Accept: application/json"

# 10. Delete a task
curl -X DELETE http://localhost:8000/api/tasks/3 -H "Accept: application/json"

# 11. Verify deletion (should return 404)
curl -X GET http://localhost:8000/api/tasks/3 -H "Accept: application/json"
```

---

## Testing Status Values

The API accepts three status values:

```bash
# Status: pending
curl -X POST http://localhost:8000/api/tasks \
  -H "Accept: application/json" -H "Content-Type: application/json" \
  -d '{"title":"Pending Task","status":"pending"}'

# Status: in_progress
curl -X POST http://localhost:8000/api/tasks \
  -H "Accept: application/json" -H "Content-Type: application/json" \
  -d '{"title":"Active Task","status":"in_progress"}'

# Status: completed
curl -X POST http://localhost:8000/api/tasks \
  -H "Accept: application/json" -H "Content-Type: application/json" \
  -d '{"title":"Done Task","status":"completed"}'
```

---

## Notes

1. **Headers are Required:**
   - `Accept: application/json` - Tells Laravel to return JSON (not HTML)
   - `Content-Type: application/json` - Tells Laravel the request body is JSON

2. **Without these headers**, Laravel might return HTML error pages instead of JSON.

3. **Port Number**: Change `8000` to your actual port if different.

4. **Task IDs**: Replace `1`, `2`, etc. with actual task IDs from your database.

5. **Date Format**: Use `YYYY-MM-DD` format for `due_date`.

6. **Status Values**: Only `pending`, `in_progress`, or `completed` are valid.
