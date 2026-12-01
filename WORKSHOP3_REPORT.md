# Workshop 3 - API Development Report

## Submission Information

**GitHub Repository:** https://github.com/GaneshxD/AdvanceFullStack

**Branch:** Workshop3

**Repository URL with Branch:** https://github.com/GaneshxD/AdvanceFullStack/tree/Workshop3

---

## Project Overview

This project implements a RESTful API for managing Tasks, Students, and Courses using Laravel. The API follows best practices including proper validation, resource transformation, and RESTful conventions.

---

## API Endpoints Implementation

### 1. Tasks API

#### Base URL
```
http://localhost:8000/api/tasks
```

#### Endpoints

| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/api/tasks` | Get all tasks |
| POST | `/api/tasks` | Create a new task |
| GET | `/api/tasks/{id}` | Get a specific task |
| PUT | `/api/tasks/{id}` | Update a task |
| DELETE | `/api/tasks/{id}` | Delete a task |

---

### 2. Students API

#### Base URL
```
http://localhost:8000/api/students
```

#### Endpoints

| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/api/students` | Get all students |
| POST | `/api/students` | Create a new student |
| GET | `/api/students/{id}` | Get a specific student |
| PUT | `/api/students/{id}` | Update a student |
| DELETE | `/api/students/{id}` | Delete a student |

#### Request Body Example (POST/PUT)
```json
{
    "name": "John Doe",
    "email": "john.doe@example.com",
    "age": 20
}
```

#### Validation Rules
- **name**: required, string, max 255 characters
- **email**: required, valid email format, unique in students table
- **age**: required, integer, minimum value of 1

---

### 3. Courses API

#### Base URL
```
http://localhost:8000/api/courses
```

#### Endpoints

| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/api/courses` | Get all courses |
| POST | `/api/courses` | Create a new course |
| GET | `/api/courses/{id}` | Get a specific course |
| PUT | `/api/courses/{id}` | Update a course |
| DELETE | `/api/courses/{id}` | Delete a course |

#### Request Body Example (POST/PUT)
```json
{
    "name": "Advanced Web Development",
    "description": "Learn modern web development techniques",
    "credits": 3
}
```

#### Validation Rules
- **name**: required, string, max 255 characters
- **description**: optional, string
- **credits**: required, integer, minimum value of 1

---

## Testing Instructions

### Prerequisites
1. Ensure Laravel development server is running:
   ```bash
   php artisan serve
   ```

2. Database is migrated and ready:
   ```bash
   php artisan migrate
   ```

### Using Postman

#### Test 1: Create a Student (POST)
- **URL:** `http://localhost:8000/api/students`
- **Method:** POST
- **Headers:** 
  - `Content-Type: application/json`
  - `Accept: application/json`
- **Body (raw JSON):**
  ```json
  {
      "name": "Alice Johnson",
      "email": "alice.johnson@example.com",
      "age": 22
  }
  ```
- **Expected Response:** 201 Created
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

#### Test 2: Get All Students (GET)
- **URL:** `http://localhost:8000/api/students`
- **Method:** GET
- **Headers:** 
  - `Accept: application/json`
- **Expected Response:** 200 OK with array of students

#### Test 3: Get Single Student (GET)
- **URL:** `http://localhost:8000/api/students/1`
- **Method:** GET
- **Headers:** 
  - `Accept: application/json`
- **Expected Response:** 200 OK with student data

#### Test 4: Update Student (PUT)
- **URL:** `http://localhost:8000/api/students/1`
- **Method:** PUT
- **Headers:** 
  - `Content-Type: application/json`
  - `Accept: application/json`
- **Body (raw JSON):**
  ```json
  {
      "name": "Alice Johnson Updated",
      "email": "alice.updated@example.com",
      "age": 23
  }
  ```
- **Expected Response:** 200 OK with updated data

#### Test 5: Delete Student (DELETE)
- **URL:** `http://localhost:8000/api/students/1`
- **Method:** DELETE
- **Headers:** 
  - `Accept: application/json`
- **Expected Response:** 204 No Content

---

#### Test 6: Create a Course (POST)
- **URL:** `http://localhost:8000/api/courses`
- **Method:** POST
- **Headers:** 
  - `Content-Type: application/json`
  - `Accept: application/json`
- **Body (raw JSON):**
  ```json
  {
      "name": "Introduction to Laravel",
      "description": "Learn Laravel framework from scratch",
      "credits": 4
  }
  ```
- **Expected Response:** 201 Created

#### Test 7: Get All Courses (GET)
- **URL:** `http://localhost:8000/api/courses`
- **Method:** GET
- **Headers:** 
  - `Accept: application/json`
- **Expected Response:** 200 OK with array of courses

#### Test 8: Get Single Course (GET)
- **URL:** `http://localhost:8000/api/courses/1`
- **Method:** GET
- **Headers:** 
  - `Accept: application/json`
- **Expected Response:** 200 OK with course data

#### Test 9: Update Course (PUT)
- **URL:** `http://localhost:8000/api/courses/1`
- **Method:** PUT
- **Headers:** 
  - `Content-Type: application/json`
  - `Accept: application/json`
- **Body (raw JSON):**
  ```json
  {
      "name": "Advanced Laravel Development",
      "description": "Deep dive into Laravel advanced features",
      "credits": 5
  }
  ```
- **Expected Response:** 200 OK with updated data

#### Test 10: Delete Course (DELETE)
- **URL:** `http://localhost:8000/api/courses/1`
- **Method:** DELETE
- **Headers:** 
  - `Accept: application/json`
- **Expected Response:** 204 No Content

---

### Testing with cURL (Alternative)

#### Create a Student
```bash
curl -X POST http://localhost:8000/api/students \
  -H "Content-Type: application/json" \
  -H "Accept: application/json" \
  -d '{
    "name": "Bob Smith",
    "email": "bob.smith@example.com",
    "age": 21
  }'
```

#### Get All Students
```bash
curl -X GET http://localhost:8000/api/students \
  -H "Accept: application/json"
```

#### Create a Course
```bash
curl -X POST http://localhost:8000/api/courses \
  -H "Content-Type: application/json" \
  -H "Accept: application/json" \
  -d '{
    "name": "Database Design",
    "description": "Learn database design principles",
    "credits": 3
  }'
```

#### Get All Courses
```bash
curl -X GET http://localhost:8000/api/courses \
  -H "Accept: application/json"
```

---

## Validation Testing

### Test Invalid Student Data
- **URL:** `http://localhost:8000/api/students`
- **Method:** POST
- **Body (invalid - missing required fields):**
  ```json
  {
      "name": "Test"
  }
  ```
- **Expected Response:** 422 Unprocessable Entity
  ```json
  {
      "message": "The email field is required. (and 1 more error)",
      "errors": {
          "email": ["The email field is required."],
          "age": ["The age field is required."]
      }
  }
  ```

### Test Invalid Email Format
- **Body (invalid email):**
  ```json
  {
      "name": "Test User",
      "email": "not-an-email",
      "age": 20
  }
  ```
- **Expected Response:** 422 Unprocessable Entity with email validation error

### Test Duplicate Email
- Create a student, then try to create another with the same email
- **Expected Response:** 422 Unprocessable Entity with unique constraint error

---

## Screenshots Guide

### For Complete Submission, Include Screenshots of:

1. **Postman Collection Overview**
   - Show all endpoints organized in folders

2. **Student Endpoints Tests:**
   - POST /api/students (successful creation)
   - GET /api/students (list all)
   - GET /api/students/{id} (single student)
   - PUT /api/students/{id} (update)
   - DELETE /api/students/{id} (delete)

3. **Course Endpoints Tests:**
   - POST /api/courses (successful creation)
   - GET /api/courses (list all)
   - GET /api/courses/{id} (single course)
   - PUT /api/courses/{id} (update)
   - DELETE /api/courses/{id} (delete)

4. **Task Endpoints Tests:**
   - POST /api/tasks (successful creation)
   - GET /api/tasks (list all)
   - GET /api/tasks/{id} (single task)
   - PUT /api/tasks/{id} (update)
   - DELETE /api/tasks/{id} (delete)

5. **Validation Error Examples:**
   - Screenshot showing 422 error for invalid student data
   - Screenshot showing 422 error for invalid course data

6. **GitHub Repository:**
   - Screenshot of the Workshop3 branch on GitHub
   - Screenshot showing the commit history

---

## Project Structure

```
app/
├── Http/
│   ├── Controllers/
│   │   └── Api/
│   │       ├── TaskController.php
│   │       ├── StudentController.php
│   │       └── CourseController.php
│   ├── Requests/
│   │   ├── Student/
│   │   │   ├── StoreStudentRequest.php
│   │   │   └── UpdateStudentRequest.php
│   │   └── Course/
│   │       ├── StoreCourseRequest.php
│   │       └── UpdateCourseRequest.php
│   └── Resources/
│       ├── TaskResource.php
│       ├── StudentResource.php
│       └── CourseResource.php
└── Models/
    ├── Task.php
    ├── Student.php
    └── Course.php
```

---

## Features Implemented

✅ RESTful API architecture
✅ Proper HTTP status codes (200, 201, 204, 404, 422)
✅ Request validation with custom Form Requests
✅ API Resources for consistent response formatting
✅ CRUD operations for Tasks, Students, and Courses
✅ Proper error handling and validation messages
✅ Laravel best practices and conventions

---

## Testing Checklist

- [ ] All Student endpoints tested and working
- [ ] All Course endpoints tested and working
- [ ] All Task endpoints tested and working
- [ ] Validation errors properly returned
- [ ] Proper HTTP status codes returned
- [ ] API returns consistent JSON structure
- [ ] Screenshots captured for all tests
- [ ] Code pushed to Workshop3 branch
- [ ] GitHub URL verified and accessible

---

## Conclusion

This API implementation demonstrates:
- Understanding of RESTful principles
- Proper Laravel API development practices
- Request validation and error handling
- Resource transformation for consistent responses
- Full CRUD functionality for multiple entities

**Submitted by:** [Your Name]
**Date:** December 1, 2024
**Branch:** Workshop3
**Repository:** https://github.com/GaneshxD/AdvanceFullStack/tree/Workshop3
