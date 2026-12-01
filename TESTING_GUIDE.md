# Workshop 3 - Quick Testing Guide

## 📋 Submission Checklist

✅ **Code pushed to GitHub:** Workshop3 branch  
✅ **GitHub URL:** https://github.com/GaneshxD/AdvanceFullStack/tree/Workshop3  
✅ **Report Created:** WORKSHOP3_REPORT.md  
✅ **Postman Collection:** Available in `postman/Workshop3-Complete-API.postman_collection.json`

---

## 🚀 Quick Start

### 1. Start Laravel Server
```bash
php artisan serve
```

### 2. Import Postman Collection
1. Open Postman
2. Click **Import** button
3. Select file: `postman/Workshop3-Complete-API.postman_collection.json`
4. Collection will be imported with all endpoints ready to test

### 3. Set Base URL
The collection uses a variable `{{base_url}}` which is set to `http://localhost:8000` by default.

---

## 📸 Screenshots to Capture

### Required Screenshots for Submission:

#### A. GitHub Screenshots
1. **Repository main page** showing Workshop3 branch
2. **Branch list** showing Workshop3 exists
3. **Commit history** showing your commits

#### B. Students API Screenshots
1. **POST /api/students** - Creating a new student (201 response)
2. **GET /api/students** - Getting all students (200 response)
3. **GET /api/students/{id}** - Getting single student (200 response)
4. **PUT /api/students/{id}** - Updating student (200 response)
5. **DELETE /api/students/{id}** - Deleting student (204 response)
6. **POST /api/students** - Validation error (422 response)

#### C. Courses API Screenshots
1. **POST /api/courses** - Creating a new course (201 response)
2. **GET /api/courses** - Getting all courses (200 response)
3. **GET /api/courses/{id}** - Getting single course (200 response)
4. **PUT /api/courses/{id}** - Updating course (200 response)
5. **DELETE /api/courses/{id}** - Deleting course (204 response)
6. **POST /api/courses** - Validation error (422 response)

#### D. Tasks API Screenshots
1. **POST /api/tasks** - Creating a new task (201 response)
2. **GET /api/tasks** - Getting all tasks (200 response)
3. **GET /api/tasks/{id}** - Getting single task (200 response)
4. **PUT /api/tasks/{id}** - Updating task (200 response)
5. **DELETE /api/tasks/{id}** - Deleting task (204 response)

---

## 🧪 Test Sequence (Recommended Order)

### Students API Testing

```
1. POST /api/students (Create Alice Johnson)
   Body: {
     "name": "Alice Johnson",
     "email": "alice.johnson@example.com",
     "age": 22
   }
   📸 Screenshot: 201 response with student data

2. GET /api/students (List all)
   📸 Screenshot: Array with Alice Johnson

3. GET /api/students/1 (Get Alice's details)
   📸 Screenshot: Single student object

4. PUT /api/students/1 (Update Alice)
   Body: {
     "name": "Alice Johnson Updated",
     "email": "alice.updated@example.com",
     "age": 23
   }
   📸 Screenshot: 200 response with updated data

5. POST /api/students (Try invalid data)
   Body: {
     "name": "Test"
   }
   📸 Screenshot: 422 validation error

6. DELETE /api/students/1
   📸 Screenshot: 204 No Content response
```

### Courses API Testing

```
1. POST /api/courses (Create Laravel course)
   Body: {
     "name": "Introduction to Laravel",
     "description": "Learn Laravel framework from scratch",
     "credits": 4
   }
   📸 Screenshot: 201 response

2. GET /api/courses (List all)
   📸 Screenshot: Array with course

3. GET /api/courses/1 (Get course details)
   📸 Screenshot: Single course object

4. PUT /api/courses/1 (Update course)
   Body: {
     "name": "Advanced Laravel Development",
     "description": "Deep dive into Laravel advanced features",
     "credits": 5
   }
   📸 Screenshot: 200 response

5. POST /api/courses (Try invalid data)
   Body: {
     "name": "Test Course"
   }
   📸 Screenshot: 422 validation error

6. DELETE /api/courses/1
   📸 Screenshot: 204 No Content response
```

### Tasks API Testing

```
1. POST /api/tasks
   Body: {
     "title": "Complete Workshop 3",
     "description": "Finish all API endpoints and testing",
     "status": "pending"
   }
   📸 Screenshot: 201 response

2. GET /api/tasks
   📸 Screenshot: Array with task

3. GET /api/tasks/1
   📸 Screenshot: Single task object

4. PUT /api/tasks/1
   Body: {
     "title": "Complete Workshop 3 - Updated",
     "description": "All done!",
     "status": "completed"
   }
   📸 Screenshot: 200 response

5. DELETE /api/tasks/1
   📸 Screenshot: 204 response
```

---

## 📊 Expected HTTP Status Codes

| Action | Status Code | Meaning |
|--------|-------------|---------|
| GET (success) | 200 | OK - Resource found and returned |
| POST (success) | 201 | Created - New resource created |
| PUT (success) | 200 | OK - Resource updated |
| DELETE (success) | 204 | No Content - Resource deleted |
| Validation Error | 422 | Unprocessable Entity - Validation failed |
| Not Found | 404 | Not Found - Resource doesn't exist |

---

## 📝 Response Format Examples

### Success Response (201 Created)
```json
{
    "data": {
        "id": 1,
        "name": "Alice Johnson",
        "email": "alice.johnson@example.com",
        "age": 22,
        "created_at": "2024-12-01T10:30:00.000000Z",
        "updated_at": "2024-12-01T10:30:00.000000Z"
    }
}
```

### Validation Error Response (422)
```json
{
    "message": "The email field is required. (and 1 more error)",
    "errors": {
        "email": ["The email field is required."],
        "age": ["The age field is required."]
    }
}
```

### Delete Success (204)
```
(No content returned, just status code 204)
```

---

## 🔍 Verification Tips

### In Postman:
- ✅ Check the **Status** indicator (should be green for 2xx codes)
- ✅ Verify **Status Code** matches expected (200, 201, 204, 422)
- ✅ Check **Response Time** (should be reasonable, < 500ms)
- ✅ Verify **Response Body** structure matches documentation
- ✅ Check **Headers** include `Content-Type: application/json`

### Screenshot Tips:
- 📸 Capture the entire Postman window showing:
  - Request URL and method
  - Request headers
  - Request body (if applicable)
  - Response status code
  - Response body
  - Response time
- 📸 Use clear, readable zoom level
- 📸 Highlight important parts if needed
- 📸 Name screenshots clearly (e.g., "students-create-success.png")

---

## 🛠️ Troubleshooting

### Server not responding?
```bash
# Check if server is running
php artisan serve

# If database errors occur
php artisan migrate:fresh
```

### 404 Errors?
- Verify URL is correct: `http://localhost:8000/api/students`
- Check server is running on port 8000
- Verify routes are registered: `php artisan route:list`

### Validation Errors?
- Check request body format (must be valid JSON)
- Verify all required fields are included
- Check field types match requirements (e.g., age must be integer)

### CORS Issues?
- Not applicable for local testing with Postman
- If testing from browser, may need CORS configuration

---

## 📦 Submission Package

Your submission should include:

1. ✅ **GitHub Repository Link**
   - Branch: Workshop3
   - URL: https://github.com/GaneshxD/AdvanceFullStack/tree/Workshop3

2. ✅ **Report Document** (WORKSHOP3_REPORT.md)
   - Includes all endpoint documentation
   - Testing instructions
   - Project structure

3. ✅ **Screenshots** (15-20 total recommended)
   - Organized by API (Students, Courses, Tasks)
   - Shows all CRUD operations
   - Includes validation error examples
   - GitHub repository views

4. ✅ **Postman Collection** (optional but helpful)
   - File: `postman/Workshop3-Complete-API.postman_collection.json`
   - Ready to import and test

---

## ✨ Bonus Points

Consider adding screenshots of:
- Multiple students/courses in a single GET request
- Pagination if implemented
- Filtering or sorting if added
- Database records (via phpMyAdmin or similar)
- Console logs showing requests
- Network tab in browser DevTools (if applicable)

---

## 📧 Final Checklist Before Submission

- [ ] All code committed to Workshop3 branch
- [ ] All code pushed to GitHub
- [ ] GitHub repository is accessible
- [ ] All 15 endpoints tested successfully
- [ ] Screenshots captured and organized
- [ ] Report document completed
- [ ] Validation errors demonstrated
- [ ] All HTTP status codes verified
- [ ] Response formats match documentation
- [ ] Project runs without errors

---

**Good luck with your submission! 🚀**

For questions or issues, refer to the main WORKSHOP3_REPORT.md document.
