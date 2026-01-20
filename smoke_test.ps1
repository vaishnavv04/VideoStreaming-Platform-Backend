$ErrorActionPreference = "Stop"

# Configuration
$baseUrl = "http://localhost:5000/api/v1/users"
$randomId = Get-Random -Minimum 1000 -Maximum 9999
$username = "user$randomId"
$email = "user$randomId@example.com"
$password = "testpass123"
$avatarFile = "test_avatar.jpg"

Write-Host "Starting Smoke Test..."
Write-Host "----------------------"
Write-Host "Target: $baseUrl"
Write-Host "Test User: $username / $email"

# Ensure dummy avatar exists
if (-not (Test-Path $avatarFile)) {
    Write-Error "Error: $avatarFile not found. Please create it first."
}

# 1. Register User
Write-Host "`n[1] Testing Registration..."
$registerUri = "$baseUrl/register"
$registerBody = @{
    fullname = "Test User $randomId"
    email = $email
    username = $username
    password = $password
    avatar = Get-Item -Path ".\$avatarFile"
}

try {
    $registerResponse = Invoke-RestMethod -Method Post -Uri $registerUri -Form $registerBody
    Write-Host "SUCCESS: User registered."
    # Write-Host $registerResponse
} catch {
    Write-Error "FAILED: Registration failed."
    if ($_.Exception.Response) {
        $reader = New-Object System.IO.StreamReader($_.Exception.Response.GetResponseStream())
        $responseBody = $reader.ReadToEnd()
        Write-Error "Server Response: $responseBody"
    } else {
        Write-Error "Error: $_"
    }
}

# 2. Login User
Write-Host "`n[2] Testing Login..."
$loginUri = "$baseUrl/login"
$loginBody = @{
    email = $email
    password = $password
} | ConvertTo-Json

try {
    $loginResponse = Invoke-RestMethod -Method Post -Uri $loginUri -Body $loginBody -ContentType "application/json" -SessionVariable "Session"
    $accessToken = $loginResponse.data.accessToken
    if ($accessToken) {
        Write-Host "SUCCESS: Login successful. Token received."
        # Write-Host "Token: $accessToken"
    } else {
        Write-Error "FAILED: Login successful but no token received."
    }
} catch {
    Write-Error "FAILED: Login failed. $_"
}

# 3. Get Current User
Write-Host "`n[3] Testing Get Current User..."
if ($accessToken) {
    $currentUserUri = "$baseUrl/current-user"
    $headers = @{ Authorization = "Bearer $accessToken" }
    
    try {
        $userResponse = Invoke-RestMethod -Method Get -Uri $currentUserUri -Headers $headers
        Write-Host "SUCCESS: Current user fetched."
        Write-Host "User ID: $($userResponse.data._id)"
    } catch {
        Write-Error "FAILED: Get Current User failed. $_"
    }
} else {
    Write-Warning "SKIPPED: Cannot test current user without access token."
}

Write-Host "`n----------------------"
Write-Host "Smoke Test Completed."
