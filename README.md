# Video Streaming App Backend

A robust backend for a video streaming application built with Node.js, Express, and MongoDB. This project includes features for user authentication, video management, and file storage via Cloudinary.

## Prerequisites

Before you begin, ensure you have the following installed:
- [Node.js](https://nodejs.org/) (v16 or higher)
- [MongoDB](https://www.mongodb.com/) (or a MongoDB Atlas account)
- npm (Node Package Manager)

## Installation

1.  **Clone the repository:**
    ```bash
    git clone <repository_url>
    cd video_streaming_app
    ```

2.  **Install dependencies:**
    ```bash
    npm install
    ```

3.  **Environment Configuration:**
    - This project requires environment variables to run.
    - Create a `.env` file in the root directory by copying the sample file:
      ```bash
      cp .env.sample .env
      ```
    - Open `.env` and fill in the required values:

    ```env
    PORT=8000
    MONGODB_URI=your_mongodb_connection_string
    CORS_ORIGIN=*
    ACCESS_TOKEN_SECRET=your_secure_access_secret
    ACCESS_TOKEN_EXPIRY=1d
    REFRESH_TOKEN_SECRET=your_secure_refresh_secret
    REFRESH_TOKEN_EXPIRY=10d
    CLOUDINARY_CLOUD_NAME=your_cloudinary_name
    CLOUDINARY_API_KEY=your_cloudinary_key
    CLOUDINARY_API_SECRET=your_cloudinary_secret
    ```

    > **Note:** You can get your Cloudinary credentials from your [Cloudinary Console](https://cloudinary.com/console).

## Running the Application

### Development Mode
Runs the server with `nodemon` for hot-reloading:
```bash
npm run dev
```

### Production Mode
Runs the server using standard Node.js:
```bash
npm start
```

## Project Structure

- `src/`: Source code
  - `controllers/`: Request handlers
  - `models/`: Database schemas
  - `routes/`: API routes definition
  - `middlewares/`: Custom middlewares (Auth, Multer, etc.)
  - `utils/`: Utility functions (Cloudinary upload, Error handling)
  - `db/`: Database connection logic

## 📖 API Documentation

This project provides a REST API. For a detailed list of available endpoints and how to consume them, please refer to the [API Reference](./API_REFERENCE.md).

### Quick Start
1. **Register**: `POST /api/v1/users/register`
2. **Login**: `POST /api/v1/users/login` (Returns Access Token)
3. **Authorized Requests**: Include `Authorization: Bearer <token>` header.

> **💡 Tip:** For copy-pasteable code snippets (cURL & PowerShell), check out the [API Testing Examples](./API_EXAMPLES.md).
