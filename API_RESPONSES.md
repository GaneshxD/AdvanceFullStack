# API Response Examples

This document shows the expected JSON responses for each API endpoint.

## Base URL
```
http://localhost:8000/api
```

## Headers Required
All requests should include:
```
Accept: application/json
Content-Type: application/json
```

---

## 1. List All Tasks
**GET** `/api/tasks`

### Response (200 OK)
```json
{
    "data": [
        {
            "id": 2,
            "title": "Complete Laravel Tutorial",
            "description": "Finish the REST API workshop for Week 3",
            "status": "in_progress",
            "completed": false,
            "due_date": "2024-12-31",
            "created_at": "2024-11-29T10:30:00.000000Z",
            "updated_at": "2024-11-29T10:30:00.000000Z"
        },
        {
            "id": 1,
            "title": "Setup Development Environment",
            "description": null,
            "status": "completed",
            "completed": true,
            "due_date": null,
            "created_at": "2024-11-28T14:20:00.000000Z",
            "updated_at": "2024-11-29T09:15:00.000000Z"
        }
    ]
}
```

---

## 2. Create Task (Valid)
**POST** `/api/tasks`

### Request Body
```json
{
    "title": "Complete Laravel Tutorial",
    "description": "Finish the REST API workshop for Week 3",
    "status": "in_progress",
    "due_date": "2024-12-31"
}
```

### Response (201 Created)
```json
{
    "data": {
        "id": 3,
        "title": "Complete Laravel Tutorial",
        "description": "Finish the REST API workshop for Week 3",
        "status": "in_progress",
        "completed": false,
        "due_date": "2024-12-31",
        "created_at": "2024-11-29T11:45:00.000000Z",
        "updated_at": "2024-11-29T11:45:00.000000Z"
    }
}
```

---

## 3. Create Task (Invalid - Validation Error)
**POST** `/api/tasks`

### Request Body (Invalid)
```json
{
    "title": "",
    "status": "invalid_status",
    "due_date": "not-a-date"
}
```

### Response (422 Unprocessable Entity)
```json
{
    "message": "The title field is required. (and 2 more errors)",
    "errors": {
        "title": [
            "The title field is required."
        ],
        "status": [
            "The selected status is invalid."
        ],
        "due_date": [
            "The due date field must be a valid date."
        ]
    }
}
```

---

## 4. Show Specific Task
**GET** `/api/tasks/1`

### Response (200 OK)
```json
{
    "data": {
        "id": 1,
        "title": "Setup Development Environment",
        "description": "Install PHP, Composer, and Laravel",
        "status": "completed",
        "completed": true,
        "due_date": "2024-11-25",
        "created_at": "2024-11-20T10:00:00.000000Z",
        "updated_at": "2024-11-25T16:30:00.000000Z"
    }
}
```

### Response (404 Not Found)
```json
{
    "message": "No query results for model [App\\Models\\Task] 9999"
}
```

---

## 5. Update Task (PUT - Full Replace)
**PUT** `/api/tasks/1`

### Request Body
```json
{
    "title": "Updated Task Title",
    "description": "This task has been updated via PUT",
    "status": "completed",
    "due_date": "2025-01-15"
}
```

### Response (200 OK)
```json
{
    "data": {
        "id": 1,
        "title": "Updated Task Title",
        "description": "This task has been updated via PUT",
        "status": "completed",
        "completed": true,
        "due_date": "2025-01-15",
        "created_at": "2024-11-20T10:00:00.000000Z",
        "updated_at": "2024-11-29T12:00:00.000000Z"
    }
}
```

---

## 6. Update Task (PATCH - Partial Update)
**PATCH** `/api/tasks/1`

### Request Body (Only updating status)
```json
{
    "status": "completed"
}
```

### Response (200 OK)
```json
{
    "data": {
        "id": 1,
        "title": "Setup Development Environment",
        "description": "Install PHP, Composer, and Laravel",
        "status": "completed",
        "completed": true,
        "due_date": "2024-11-25",
        "created_at": "2024-11-20T10:00:00.000000Z",
        "updated_at": "2024-11-29T12:15:00.000000Z"
    }
}
```

---

## 7. Delete Task
**DELETE** `/api/tasks/1`

### Response (204 No Content)
```
(Empty response body with 204 status code)
```

---

## 8. Show Deleted Task (404 Test)
**GET** `/api/tasks/9999`

### Response (404 Not Found)
```json
{
    "message": "No query results for model [App\\Models\\Task] 9999"
}
```

---

## Status Codes Summary

| Status Code | Meaning | When Used |
|------------|---------|-----------|
| 200 | OK | Successful GET, PUT, or PATCH |
| 201 | Created | Successful POST (resource created) |
| 204 | No Content | Successful DELETE (no body returned) |
| 404 | Not Found | Resource doesn't exist |
| 422 | Unprocessable Entity | Validation failed |

---

## Task Resource Structure

Every task returned by the API has this structure:

```typescript
{
    id: number;              // Auto-increment primary key
    title: string;           // Task title (required, max 255 chars)
    description: string|null;// Task description (optional)
    status: string;          // One of: pending, in_progress, completed
    completed: boolean;      // Computed: true if status === 'completed'
    due_date: string|null;   // ISO date (Y-m-d) or null
    created_at: string;      // ISO 8601 timestamp
    updated_at: string;      // ISO 8601 timestamp
}
```

---

## Validation Rules

### StoreTaskRequest (POST)
- `title`: required, string, max:255
- `description`: nullable, string
- `status`: required, in:pending,in_progress,completed
- `due_date`: nullable, date

### UpdateTaskRequest (PUT/PATCH)
- `title`: sometimes|required, string, max:255
- `description`: sometimes|nullable, string
- `status`: sometimes|required, in:pending,in_progress,completed
- `due_date`: sometimes|nullable, date

The `sometimes` prefix allows PATCH requests to update only specific fields.
