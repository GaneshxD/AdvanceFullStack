# Week 3 Workshop - REST APIs in Laravel

Complete implementation of a RESTful Task API with Laravel, including MVC web interface and JSON API endpoints.

## 📁 What's Included

This workshop folder contains all files needed to add Task management functionality (both web MVC and REST API) to your Laravel project from Workshop 2.

## 🎯 Learning Objectives

- Create RESTful API endpoints with proper HTTP methods and status codes
- Use Laravel Form Requests for validation
- Transform Eloquent models to JSON with API Resources
- Implement route model binding for automatic 404 handling
- Configure JSON error responses for API routes
- Test APIs with Postman and cURL

## 📦 Files Structure

```
Workshop/
├── app/
│   ├── Http/
│   │   ├── Controllers/
│   │   │   ├── TaskController.php           # MVC controller
│   │   │   └── Api/
│   │   │       └── TaskController.php       # API controller
│   │   ├── Requests/
│   │   │   ├── StoreTaskRequest.php         # Create validation
│   │   │   └── UpdateTaskRequest.php        # Update validation
│   │   └── Resources/
│   │       └── TaskResource.php             # JSON transformer
│   └── Models/
│       └── Task.php                         # Eloquent model
├── database/
│   └── migrations/
│       └── xxxx_create_tasks_table.php      # Tasks table schema
├── resources/
│   └── views/
│       └── task/
│           ├── list.blade.php               # List view
│           ├── create.blade.php             # Create form
│           ├── edit.blade.php               # Edit form
│           └── detail.blade.php             # Detail view
├── routes/
│   ├── web.php                              # Web routes (updated)
│   └── api.php                              # API routes
├── bootstrap/
│   └── app.php                              # App config with JSON errors
├── postman/
│   └── Tasks-API.postman_collection.json    # Postman tests
└── Documentation/
    ├── WEEK3_SETUP.md                       # Setup guide
    ├── API_RESPONSES.md                     # Response examples
    ├── CURL_COMMANDS.md                     # cURL examples
    ├── INSTALLATION_COMMANDS.md             # Install steps
    ├── QUICK_REFERENCE.md                   # Quick reference
    ├── test-api.sh                          # Bash test script
    └── test-api.ps1                         # PowerShell test script
```

## 🚀 Quick Start

### 1. Prerequisites
- Completed Workshop 1 and Workshop 2
- Laravel project with database configured

### 2. Copy Files
Copy all files from this folder into your Laravel project root.

### 3. Install API Support
```bash
php artisan install:api
```

### 4. Run Migration
```bash
php artisan migrate
```

### 5. Start Server
```bash
php artisan serve
```

### 6. Test Web Interface
Open: http://localhost:8000/tasks

### 7. Test API
Import Postman collection or use cURL commands from documentation.

## 🧪 Testing

### Web Interface (MVC)
- **List:** http://localhost:8000/tasks
- **Create:** http://localhost:8000/tasks/create
- **View:** http://localhost:8000/tasks/1
- **Edit:** http://localhost:8000/tasks/1/edit
- **Delete:** Click delete button on list page

### API Endpoints

**List all tasks:**
```bash
curl http://localhost:8000/api/tasks -H "Accept: application/json"
```

**Create task:**
```bash
curl -X POST http://localhost:8000/api/tasks \
  -H "Accept: application/json" \
  -H "Content-Type: application/json" \
  -d '{"title":"My Task","status":"pending","due_date":"2024-12-31"}'
```

**Show task:**
```bash
curl http://localhost:8000/api/tasks/1 -H "Accept: application/json"
```

**Update task:**
```bash
curl -X PATCH http://localhost:8000/api/tasks/1 \
  -H "Accept: application/json" \
  -H "Content-Type: application/json" \
  -d '{"status":"completed"}'
```

**Delete task:**
```bash
curl -X DELETE http://localhost:8000/api/tasks/1 -H "Accept: application/json"
```

### Automated Test Scripts

**Bash (Linux/Mac):**
```bash
bash test-api.sh
```

**PowerShell (Windows):**
```powershell
.\test-api.ps1
```

## 📋 API Endpoints Summary

| Method | Endpoint | Description | Status |
|--------|----------|-------------|--------|
| GET | /api/tasks | List all tasks (latest first) | 200 |
| POST | /api/tasks | Create new task | 201 |
| GET | /api/tasks/{id} | Show specific task | 200/404 |
| PUT | /api/tasks/{id} | Update task (all fields) | 200 |
| PATCH | /api/tasks/{id} | Update task (partial) | 200 |
| DELETE | /api/tasks/{id} | Delete task | 204 |

## 🎓 Key Concepts Covered

### 1. RESTful API Design
- Proper HTTP verbs (GET, POST, PUT, PATCH, DELETE)
- Meaningful status codes (200, 201, 204, 404, 422)
- Resource-based URL structure

### 2. Laravel API Features
- **API Resources** - Transform models to consistent JSON
- **Form Requests** - Centralized validation
- **Route Model Binding** - Automatic 404 handling
- **API Routes** - Separate from web routes
- **JSON Error Handling** - Configured in bootstrap/app.php

### 3. Validation
- **StoreTaskRequest** - Required fields for creation
- **UpdateTaskRequest** - Optional fields with "sometimes" for partial updates
- Returns 422 with field-specific error messages

### 4. Status Field
- Enum type with three values: `pending`, `in_progress`, `completed`
- Validated on create and update
- Computed `completed` boolean in API response

### 5. Date Handling
- `due_date` stored as DATE in database
- Cast to Carbon date object in model
- Formatted as Y-m-d in API response

## 📚 Documentation

Comprehensive documentation is included:

1. **QUICK_REFERENCE.md** - Start here! Quick commands and examples
2. **WEEK3_SETUP.md** - Detailed setup instructions and explanations
3. **CURL_COMMANDS.md** - Complete cURL command reference
4. **API_RESPONSES.md** - Expected JSON responses for all endpoints
5. **INSTALLATION_COMMANDS.md** - Step-by-step installation guide

## ✅ Testing Checklist

| Test | Expected Result |
|------|----------------|
| GET /api/tasks | 200, array of tasks |
| POST /api/tasks (valid) | 201, created task with all fields |
| POST /api/tasks (invalid) | 422, validation errors object |
| GET /api/tasks/1 | 200, single task object |
| GET /api/tasks/9999 | 404, JSON error message |
| PUT /api/tasks/1 | 200, updated task |
| PATCH /api/tasks/1 | 200, partially updated task |
| DELETE /api/tasks/1 | 204, no content |
| GET deleted task | 404, JSON error message |
| Web: /tasks | Task list page loads |
| Web: Create form | Form submits and validates |

## 🔧 Troubleshooting

### API returns HTML instead of JSON
**Solution:** Add header `Accept: application/json` to all requests

### Routes not found
**Solution:** Run `php artisan route:clear` and `php artisan route:list`

### Validation not working
**Solution:** Check Form Requests - remove or modify `authorize()` method

### 404 returns HTML not JSON
**Solution:** Verify `bootstrap/app.php` has `shouldRenderJsonWhen()` configuration

### Migration fails
**Solution:** Check database connection in `.env` file

## 🎯 Next Steps

After completing this workshop, you can:

1. **Add Authentication:**
   - Implement Laravel Sanctum for API tokens
   - Protect routes with middleware

2. **Add Relationships:**
   - Tasks belong to Users
   - Add `user_id` foreign key

3. **Enhance API:**
   - Add pagination to list endpoint
   - Implement filtering and search
   - Add sorting options

4. **Add Testing:**
   - Write Feature tests for API endpoints
   - Test validation rules
   - Test error handling

5. **Deploy:**
   - Set up production database
   - Configure environment variables
   - Deploy to hosting service

## 📖 Related Workshops

- **Workshop 1:** Database migrations and Eloquent models
- **Workshop 2:** MVC pattern, controllers, Form Requests, Blade views
- **Workshop 3:** REST APIs and JSON responses (this workshop)
- **Workshop 4:** Authentication with Laravel Sanctum (coming next)

## 🤝 Support

If you encounter issues:

1. Check the documentation files in this folder
2. Run `php artisan route:list` to verify routes
3. Check Laravel logs in `storage/logs/laravel.log`
4. Verify database connection and migrations
5. Ensure all files were copied correctly

## 📝 License

This workshop is part of the Advanced Full Stack Development course.

---

**Happy coding! 🚀**
