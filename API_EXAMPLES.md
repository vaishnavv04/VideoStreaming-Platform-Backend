# API Testing Examples

Here are some examples to test the API using **cURL** (standard command line tool) and **PowerShell**.

## 1. Register User (Requires File Upload)
> **Note:** Ensure you have a file named `test_avatar.jpg` in the current directory, or change the path in the command.

### cURL (Git Bash / WSL / Mac / Linux)
```bash
curl -X POST http://localhost:5000/api/v1/users/register \
  -F "fullname=John Doe" \
  -F "email=johndoe@example.com" \
  -F "username=johndoe123" \
  -F "password=password123" \
  -F "avatar=@test_avatar.jpg"
```

### cURL (Windows CMD / PowerShell)
> Use `cmd /c` to run actual cURL in PowerShell.

```powershell
cmd /c curl -X POST http://localhost:5000/api/v1/users/register -F "fullname=John Doe" -F "email=johndoe@example.com" -F "username=johndoe123" -F "password=password123" -F "avatar=@test_avatar.jpg"
```

### PowerShell (Windows)
```powershell
$uri = "http://localhost:5000/api/v1/users/register"
$body = @{
    fullname = "John Doe"
    email = "johndoe@example.com"
    username = "johndoe123"
    password = "password123"
    avatar = Get-Item -Path ".\test_avatar.jpg"
}
Invoke-RestMethod -Method Post -Uri $uri -Form $body
```

## 2. Login User

### cURL
```bash
curl -X POST http://localhost:5000/api/v1/users/login \
  -H "Content-Type: application/json" \
  -d '{
    "email": "johndoe@example.com",
    "password": "password123"
  }'
```

### PowerShell
```powershell
$uri = "http://localhost:5000/api/v1/users/login"
$body = @{
    email = "johndoe@example.com"
    password = "password123"
} | ConvertTo-Json

$response = Invoke-RestMethod -Method Post -Uri $uri -Body $body -ContentType "application/json" -SessionVariable "Session"
# The Access Token is usually returned in the response body or cookies
Write-Host "Response: $response"
```

## 3. Get Current User (Protected Route)

### cURL
Replace `<ACCESS_TOKEN>` with the token received from the Login response.
```bash
curl -X GET http://localhost:5000/api/v1/users/current-user \
  -H "Authorization: Bearer <ACCESS_TOKEN>"
```

### PowerShell
Assuming `$response` from the login step contains the `accessToken`:
```powershell
$token = $response.data.accessToken
$headers = @{ Authorization = "Bearer $token" }
Invoke-RestMethod -Method Get -Uri "http://localhost:5000/api/v1/users/current-user" -Headers $headers
```
