# Week 3: REST APIs in Laravel - Setup Instructions

This document explains how to set up the Task REST API on top of your existing Workshop 2 Laravel project.

## Prerequisites

- Completed Workshop 1 and Workshop 2
- Laravel project with Students and Courses already working
- Database configured and migrations run

## Setup Steps

### 1. Copy Files

Copy all files from this Week 3 workshop folder into your Laravel project root, merging with existing files.

### 2. Install API Support (Laravel Sanctum)

Run this command to enable API routing:

```bash
php artisan install:api
```

This command will:
- Install Laravel Sanctum
- Create `routes/api.php` (or update if it exists)
- Publish Sanctum configuration
- Add API route registration to `bootstrap/app.php`

### 3. Run Migrations

Create the tasks table:

```bash
php artisan migrate
```

This will create the `tasks` table with:
- `id` (primary key)
- `title` (string, required)
- `description` (text, nullable)
- `status` (enum: pending, in_progress, completed)
- `due_date` (date, nullable)
- `timestamps` (created_at, updated_at)

### 4. Clear Cache

```bash
php artisan optimize:clear
```

### 5. Verify Routes

Check that all routes are registered correctly:

```bash
php artisan route:list --path=api
```

You should see 5 API routes:
- `GET    /api/tasks` - List all tasks
- `POST   /api/tasks` - Create new task
- `GET    /api/tasks/{task}` - Show specific task
- `PUT    /api/tasks/{task}` - Update task (full)
- `PATCH  /api/tasks/{task}` - Update task (partial)
- `DELETE /api/tasks/{task}` - Delete task

Web routes:
```bash
php artisan route:list --path=tasks
```

You should see 7 web routes for the MVC interface (tasks.index, tasks.create, etc.)

### 6. Start the Server

```bash
php artisan serve
```

### 7. Test the Web Interface

Open your browser:
- **Tasks List**: http://localhost:8000/tasks
- **Create Task**: http://localhost:8000/tasks/create

### 8. Test the API with Postman

1. Import the collection: `postman/Tasks-API.postman_collection.json`
2. The collection uses a variable `{{base_url}}` set to `http://localhost:8000`
3. Run the requests in order:
   - List All Tasks (empty initially)
   - Create Task (Valid) - should return 201
   - Create Task (Invalid) - should return 422 with validation errors
   - Show Task - should return 200 with task data
   - Update Task (PUT) - should return 200
   - Update Task (PATCH) - should return 200
   - Delete Task - should return 204 (no content)
   - Show Deleted Task - should return 404 JSON error

## Files Created/Modified

### New Files Created:
- `app/Models/Task.php` - Task Eloquent model
- `app/Http/Controllers/TaskController.php` - MVC controller
- `app/Http/Controllers/Api/TaskController.php` - API controller
- `app/Http/Requests/StoreTaskRequest.php` - Validation for creating tasks
- `app/Http/Requests/UpdateTaskRequest.php` - Validation for updating tasks
- `app/Http/Resources/TaskResource.php` - API resource transformer
- `database/migrations/xxxx_create_tasks_table.php` - Tasks table migration
- `routes/api.php` - API routes
- `resources/views/task/list.blade.php` - Task list view
- `resources/views/task/create.blade.php` - Create task form
- `resources/views/task/edit.blade.php` - Edit task form
- `resources/views/task/detail.blade.php` - Task detail view
- `postman/Tasks-API.postman_collection.json` - Postman test collection
- `bootstrap/app.php` - Application bootstrap with JSON error handling

### Modified Files:
- `routes/web.php` - Added Task resource routes
- `resources/views/layouts/app.blade.php` - Added Tasks link to navigation

## Key Concepts Demonstrated

### 1. API Resources
- Transform Eloquent models to consistent JSON responses
- Add computed properties (e.g., `completed` boolean)
- Format dates consistently

### 2. Form Requests
- Centralized validation logic
- Reusable across MVC and API controllers
- `StoreTaskRequest` - requires all fields
- `UpdateTaskRequest` - uses `sometimes` for partial updates

### 3. API Controller
- Uses `apiResource()` routing (no create/edit methods)
- Returns appropriate HTTP status codes (200, 201, 204, 404, 422)
- Route model binding for automatic 404 handling

### 4. JSON Error Handling
- Configured in `bootstrap/app.php`
- Returns JSON errors for all `/api/*` routes
- Validation errors return 422 with field-specific messages
- Model not found returns 404 JSON response

### 5. RESTful Design
- Proper HTTP verbs (GET, POST, PUT, PATCH, DELETE)
- Consistent URL structure (`/api/tasks`, `/api/tasks/{id}`)
- Standard status codes
- JSON request/response format

## Testing Checklist

| Test | Expected Result |
| --- | --- |
| GET /api/tasks | 200, array of tasks |
| POST /api/tasks (valid) | 201, created task |
| POST /api/tasks (invalid) | 422, validation errors |
| GET /api/tasks/1 | 200, single task |
| GET /api/tasks/9999 | 404, JSON error |
| PUT /api/tasks/1 | 200, updated task |
| PATCH /api/tasks/1 | 200, partially updated task |
| DELETE /api/tasks/1 | 204, no content |
| Web: /tasks | Task list page loads |
| Web: /tasks/create | Create form works |

## Troubleshooting

### Routes not found
Run: `php artisan route:clear && php artisan route:list`

### Validation not working
Check that Form Requests don't have `authorize()` returning false

### API returns HTML instead of JSON
Ensure requests include header: `Accept: application/json`

### 404 errors not returning JSON
Verify `bootstrap/app.php` has the `shouldRenderJsonWhen()` configuration

## Next Steps

- Add authentication with Laravel Sanctum
- Implement task filtering and search
- Add pagination to task list
- Create relationships (tasks belong to users)
- Add API rate limiting
