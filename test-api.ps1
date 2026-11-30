# Tasks API Test Script for Windows PowerShell
# Run this after setting up the Laravel project and starting the server

$BaseUrl = "http://localhost:8000/api"
$Headers = @{
    "Accept" = "application/json"
    "Content-Type" = "application/json"
}

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Tasks REST API Test Suite" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Test 1: List all tasks
Write-Host "1. Testing GET /api/tasks (List All)" -ForegroundColor Yellow
try {
    $response = Invoke-RestMethod -Uri "$BaseUrl/tasks" -Method Get -Headers $Headers
    $response | ConvertTo-Json -Depth 10
} catch {
    Write-Host "Error: $_" -ForegroundColor Red
}
Write-Host ""; Read-Host "Press Enter to continue"

# Test 2: Create task with valid data
Write-Host "2. Testing POST /api/tasks (Create - Valid)" -ForegroundColor Yellow
$body = @{
    title = "Complete Laravel Tutorial"
    description = "Finish the REST API workshop"
    status = "in_progress"
    due_date = "2024-12-31"
} | ConvertTo-Json

try {
    $response = Invoke-RestMethod -Uri "$BaseUrl/tasks" -Method Post -Headers $Headers -Body $body
    $response | ConvertTo-Json -Depth 10
} catch {
    Write-Host "Error: $_" -ForegroundColor Red
}
Write-Host ""; Read-Host "Press Enter to continue"

# Test 3: Create task with invalid data
Write-Host "3. Testing POST /api/tasks (Create - Invalid)" -ForegroundColor Yellow
$body = @{
    title = ""
    status = "invalid_status"
} | ConvertTo-Json

try {
    $response = Invoke-RestMethod -Uri "$BaseUrl/tasks" -Method Post -Headers $Headers -Body $body
    $response | ConvertTo-Json -Depth 10
} catch {
    $errorResponse = $_.ErrorDetails.Message | ConvertFrom-Json
    Write-Host "Validation Error (422):" -ForegroundColor Green
    $errorResponse | ConvertTo-Json -Depth 10
}
Write-Host ""; Read-Host "Press Enter to continue"

# Test 4: Create another valid task
Write-Host "4. Creating another task..." -ForegroundColor Yellow
$body = @{
    title = "Setup Development Environment"
    status = "completed"
    due_date = "2024-11-20"
} | ConvertTo-Json

try {
    $response = Invoke-RestMethod -Uri "$BaseUrl/tasks" -Method Post -Headers $Headers -Body $body
    $response | ConvertTo-Json -Depth 10
} catch {
    Write-Host "Error: $_" -ForegroundColor Red
}
Write-Host ""; Read-Host "Press Enter to continue"

# Test 5: List all tasks again
Write-Host "5. Testing GET /api/tasks (Should show 2 tasks)" -ForegroundColor Yellow
try {
    $response = Invoke-RestMethod -Uri "$BaseUrl/tasks" -Method Get -Headers $Headers
    $response | ConvertTo-Json -Depth 10
} catch {
    Write-Host "Error: $_" -ForegroundColor Red
}
Write-Host ""; Read-Host "Press Enter to continue"

# Test 6: Show specific task
Write-Host "6. Testing GET /api/tasks/1 (Show Specific)" -ForegroundColor Yellow
try {
    $response = Invoke-RestMethod -Uri "$BaseUrl/tasks/1" -Method Get -Headers $Headers
    $response | ConvertTo-Json -Depth 10
} catch {
    Write-Host "Error: $_" -ForegroundColor Red
}
Write-Host ""; Read-Host "Press Enter to continue"

# Test 7: Update task with PUT
Write-Host "7. Testing PUT /api/tasks/1 (Full Update)" -ForegroundColor Yellow
$body = @{
    title = "Updated Task Title"
    description = "Updated via PUT"
    status = "completed"
    due_date = "2025-01-15"
} | ConvertTo-Json

try {
    $response = Invoke-RestMethod -Uri "$BaseUrl/tasks/1" -Method Put -Headers $Headers -Body $body
    $response | ConvertTo-Json -Depth 10
} catch {
    Write-Host "Error: $_" -ForegroundColor Red
}
Write-Host ""; Read-Host "Press Enter to continue"

# Test 8: Update task with PATCH
Write-Host "8. Testing PATCH /api/tasks/1 (Partial Update - Status Only)" -ForegroundColor Yellow
$body = @{
    status = "in_progress"
} | ConvertTo-Json

try {
    $response = Invoke-RestMethod -Uri "$BaseUrl/tasks/1" -Method Patch -Headers $Headers -Body $body
    $response | ConvertTo-Json -Depth 10
} catch {
    Write-Host "Error: $_" -ForegroundColor Red
}
Write-Host ""; Read-Host "Press Enter to continue"

# Test 9: Show non-existent task
Write-Host "9. Testing GET /api/tasks/9999 (Should return 404)" -ForegroundColor Yellow
try {
    $response = Invoke-RestMethod -Uri "$BaseUrl/tasks/9999" -Method Get -Headers $Headers
    $response | ConvertTo-Json -Depth 10
} catch {
    $errorResponse = $_.ErrorDetails.Message | ConvertFrom-Json
    Write-Host "404 Error (Expected):" -ForegroundColor Green
    $errorResponse | ConvertTo-Json -Depth 10
}
Write-Host ""; Read-Host "Press Enter to continue"

# Test 10: Delete task
Write-Host "10. Testing DELETE /api/tasks/1 (Should return 204 No Content)" -ForegroundColor Yellow
try {
    Invoke-RestMethod -Uri "$BaseUrl/tasks/1" -Method Delete -Headers $Headers
    Write-Host "Success: Task deleted (204 No Content)" -ForegroundColor Green
} catch {
    Write-Host "Error: $_" -ForegroundColor Red
}
Write-Host ""; Read-Host "Press Enter to continue"

# Test 11: Try to show deleted task
Write-Host "11. Testing GET /api/tasks/1 (Should return 404 after deletion)" -ForegroundColor Yellow
try {
    $response = Invoke-RestMethod -Uri "$BaseUrl/tasks/1" -Method Get -Headers $Headers
    $response | ConvertTo-Json -Depth 10
} catch {
    $errorResponse = $_.ErrorDetails.Message | ConvertFrom-Json
    Write-Host "404 Error (Expected - Task was deleted):" -ForegroundColor Green
    $errorResponse | ConvertTo-Json -Depth 10
}
Write-Host ""

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Test Suite Complete!" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
