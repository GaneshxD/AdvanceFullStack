#!/bin/bash

# Tasks API Test Script
# Run this after setting up the Laravel project and starting the server

BASE_URL="http://localhost:8000/api"
HEADERS='-H "Accept: application/json" -H "Content-Type: application/json"'

echo "========================================"
echo "  Tasks REST API Test Suite"
echo "========================================"
echo ""

# Test 1: List all tasks (should be empty initially)
echo "1. Testing GET /api/tasks (List All)"
curl -s -X GET ${BASE_URL}/tasks ${HEADERS} | jq '.'
echo ""
echo "Press Enter to continue..."; read

# Test 2: Create task with valid data
echo "2. Testing POST /api/tasks (Create - Valid)"
curl -s -X POST ${BASE_URL}/tasks ${HEADERS} \
  -d '{"title":"Complete Laravel Tutorial","description":"Finish the REST API workshop","status":"in_progress","due_date":"2024-12-31"}' | jq '.'
echo ""
echo "Press Enter to continue..."; read

# Test 3: Create task with invalid data (validation error)
echo "3. Testing POST /api/tasks (Create - Invalid)"
curl -s -X POST ${BASE_URL}/tasks ${HEADERS} \
  -d '{"title":"","status":"invalid_status"}' | jq '.'
echo ""
echo "Press Enter to continue..."; read

# Test 4: Create another valid task
echo "4. Creating another task..."
curl -s -X POST ${BASE_URL}/tasks ${HEADERS} \
  -d '{"title":"Setup Development Environment","status":"completed","due_date":"2024-11-20"}' | jq '.'
echo ""
echo "Press Enter to continue..."; read

# Test 5: List all tasks again
echo "5. Testing GET /api/tasks (Should show 2 tasks)"
curl -s -X GET ${BASE_URL}/tasks ${HEADERS} | jq '.'
echo ""
echo "Press Enter to continue..."; read

# Test 6: Show specific task
echo "6. Testing GET /api/tasks/1 (Show Specific)"
curl -s -X GET ${BASE_URL}/tasks/1 ${HEADERS} | jq '.'
echo ""
echo "Press Enter to continue..."; read

# Test 7: Update task with PUT
echo "7. Testing PUT /api/tasks/1 (Full Update)"
curl -s -X PUT ${BASE_URL}/tasks/1 ${HEADERS} \
  -d '{"title":"Updated Task Title","description":"Updated via PUT","status":"completed","due_date":"2025-01-15"}' | jq '.'
echo ""
echo "Press Enter to continue..."; read

# Test 8: Update task with PATCH
echo "8. Testing PATCH /api/tasks/1 (Partial Update - Status Only)"
curl -s -X PATCH ${BASE_URL}/tasks/1 ${HEADERS} \
  -d '{"status":"in_progress"}' | jq '.'
echo ""
echo "Press Enter to continue..."; read

# Test 9: Show non-existent task (404 test)
echo "9. Testing GET /api/tasks/9999 (Should return 404)"
curl -s -X GET ${BASE_URL}/tasks/9999 ${HEADERS} | jq '.'
echo ""
echo "Press Enter to continue..."; read

# Test 10: Delete task
echo "10. Testing DELETE /api/tasks/1 (Should return 204 No Content)"
curl -s -X DELETE ${BASE_URL}/tasks/1 ${HEADERS} -v
echo ""
echo "Press Enter to continue..."; read

# Test 11: Try to show deleted task
echo "11. Testing GET /api/tasks/1 (Should return 404 after deletion)"
curl -s -X GET ${BASE_URL}/tasks/1 ${HEADERS} | jq '.'
echo ""

echo "========================================"
echo "  Test Suite Complete!"
echo "========================================"
