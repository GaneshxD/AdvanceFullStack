# Installation Commands

After copying these files to your Laravel project, run these commands in order:

## 1. Enable API Support
```bash
php artisan install:api
```

**What this does:**
- Installs Laravel Sanctum for API authentication
- Creates or updates `routes/api.php`
- Publishes Sanctum configuration files
- Adds API route registration to `bootstrap/app.php`

**Note:** If `routes/api.php` already exists in your project, the command will ask if you want to overwrite it. Choose "No" and manually merge the Task routes.

---

## 2. Run Database Migration
```bash
php artisan migrate
```

This creates the `tasks` table with the following structure:
- `id` - Primary key
- `title` - VARCHAR(255), required
- `description` - TEXT, nullable
- `status` - ENUM('pending', 'in_progress', 'completed'), default 'pending'
- `due_date` - DATE, nullable
- `created_at`, `updated_at` - Timestamps

---

## 3. Clear Application Cache
```bash
php artisan optimize:clear
```

This clears all cached data:
- Route cache
- Config cache
- View cache
- Application cache

---

## 4. Verify Routes
```bash
php artisan route:list --path=api
```

Expected output (5 routes):
```
GET     /api/tasks           → Api\TaskController@index
POST    /api/tasks           → Api\TaskController@store
GET     /api/tasks/{task}    → Api\TaskController@show
PUT     /api/tasks/{task}    → Api\TaskController@update
PATCH   /api/tasks/{task}    → Api\TaskController@update
DELETE  /api/tasks/{task}    → Api\TaskController@destroy
```

Also verify web routes:
```bash
php artisan route:list --path=tasks
```

Expected output (7 routes):
```
GET     /tasks                → TaskController@index
POST    /tasks                → TaskController@store
GET     /tasks/create         → TaskController@create
GET     /tasks/{task}         → TaskController@show
PUT     /tasks/{task}         → TaskController@update
PATCH   /tasks/{task}         → TaskController@update
DELETE  /tasks/{task}         → TaskController@destroy
GET     /tasks/{task}/edit    → TaskController@edit
```

---

## 5. Start Development Server
```bash
php artisan serve
```

The application will be available at: http://localhost:8000

---

## Testing

### Web Interface
- List: http://localhost:8000/tasks
- Create: http://localhost:8000/tasks/create

### API Endpoints
Use Postman to import the collection at `postman/Tasks-API.postman_collection.json`

Or test with curl:

```bash
# List all tasks
curl -X GET http://localhost:8000/api/tasks \
  -H "Accept: application/json"

# Create a task
curl -X POST http://localhost:8000/api/tasks \
  -H "Accept: application/json" \
  -H "Content-Type: application/json" \
  -d '{
    "title": "Test Task",
    "description": "This is a test",
    "status": "pending",
    "due_date": "2024-12-31"
  }'

# Show a task
curl -X GET http://localhost:8000/api/tasks/1 \
  -H "Accept: application/json"

# Update a task (PATCH)
curl -X PATCH http://localhost:8000/api/tasks/1 \
  -H "Accept: application/json" \
  -H "Content-Type: application/json" \
  -d '{
    "status": "completed"
  }'

# Delete a task
curl -X DELETE http://localhost:8000/api/tasks/1 \
  -H "Accept: application/json"
```

---

## Troubleshooting

### "Class 'Laravel\Sanctum\SanctumServiceProvider' not found"
Run: `composer require laravel/sanctum`

### Routes not found after install:api
Run: `php artisan route:cache` or `php artisan route:clear`

### Migration fails with "table already exists"
If you've already created a tasks table, rename or drop it first:
```bash
php artisan migrate:rollback --step=1
# or manually drop the table
```

### API returns HTML instead of JSON
Make sure your request includes the header:
```
Accept: application/json
```

### Validation doesn't work
Check that both Form Request classes exist and don't have `authorize()` returning false.
