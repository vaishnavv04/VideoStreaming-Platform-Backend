# API Reference

Base URL: `http://localhost:5000/api/v1/users`

## Authentication

### Register User
- **Endpoint:** `POST /register`
- **Description:** Create a new user account.
- **Content-Type:** `multipart/form-data`
- **Body:**
    - `username` (text, required)
    - `email` (text, required)
    - `fullname` (text, required)
    - `password` (text, required)
    - `avatar` (file, required)
    - `coverImage` (file, optional)

### Login User
- **Endpoint:** `POST /login`
- **Description:** Authenticate a user and receive access/refresh tokens.
- **Content-Type:** `application/json`
- **Body:**
    - `email` or `username` (text, required)
    - `password` (text, required)
- **Response:** Returns `accessToken` and `refreshToken`.

### Logout User
- **Endpoint:** `POST /logout`
- **Headers:** `Authorization: Bearer <accessToken>`
- **Description:** Clear the user's session.

### Refresh Token
- **Endpoint:** `POST /refresh-token`
- **Body:**
    - `refreshToken` (text, required if not in cookies)

## User Profile

### Get Current User
- **Endpoint:** `GET /current-user`
- **Headers:** `Authorization: Bearer <accessToken>`

### Update Account Details
- **Endpoint:** `PATCH /update-account`
- **Headers:** `Authorization: Bearer <accessToken>`
- **Body:**
    - `fullname` (text)
    - `email` (text)

### Update Avatar
- **Endpoint:** `PATCH /avatar`
- **Headers:** `Authorization: Bearer <accessToken>`
- **Content-Type:** `multipart/form-data`
- **Body:**
    - `avatar` (file)

### Update Cover Image
- **Endpoint:** `PATCH /cover-image`
- **Headers:** `Authorization: Bearer <accessToken>`
- **Content-Type:** `multipart/form-data`
- **Body:**
    - `coverImage` (file)

### Change Password
- **Endpoint:** `POST /change-password`
- **Headers:** `Authorization: Bearer <accessToken>`
- **Body:**
    - `oldPassword` (text)
    - `newPassword` (text)

### Get Channel Profile
- **Endpoint:** `GET /c/:username`
- **Headers:** `Authorization: Bearer <accessToken>`

### Get Watch History
- **Endpoint:** `GET /history`
- **Headers:** `Authorization: Bearer <accessToken>`
