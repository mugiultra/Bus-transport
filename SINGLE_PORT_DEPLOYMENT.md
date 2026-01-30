# Single Port Deployment Guide

This project has been configured to run both the frontend (React) and backend (Spring Boot) on the **same port (8080)**.

## How It Works

1. **Frontend Build**: The React frontend is built during the Maven build process using the `frontend-maven-plugin`
2. **Static Resources**: Built frontend files are copied to `src/main/resources/static/`
3. **Single Port**: Spring Boot serves both static frontend files and REST API endpoints on port 8080
4. **Routing**: The `FrontendController` handles SPA routing by forwarding non-API requests to `index.html`

## Building and Running

### Option 1: Quick Build & Run (Recommended)

Run the batch file:
```batch
build-and-run.bat
```

This will:
- Build the entire project (frontend + backend)
- Start the application on `http://localhost:8080`

### Option 2: Manual Build

Using Maven:
```bash
mvn clean package
java -jar target/demo-0.0.1-SNAPSHOT.jar
```

### Option 3: Development Mode (Separate Terminals)

**Terminal 1 - Backend:**
```bash
mvn spring-boot:run
```

**Terminal 2 - Frontend (in the frontend directory):**
```bash
npm install
npm start
```

Then configure the frontend to use the backend API:
- The frontend will run on `http://localhost:3000`
- It will proxy API requests to `http://localhost:8080/api`

## Configuration Files Modified

1. **pom.xml**
   - Added `frontend-maven-plugin` to build React frontend
   - Added `maven-resources-plugin` to copy built files to Spring Boot static resources

2. **src/main/java/com/example/demo/config/SecurityConfig.java**
   - Updated to serve static resources
   - Added CORS configuration for same-port deployment

3. **src/main/java/com/example/demo/controller/FrontendController.java** (New)
   - Handles SPA routing (forwards non-API requests to index.html)

4. **frontend/src/services/api.js**
   - Updated API base URL from `http://localhost:8080/api` to `/api` (relative URL)

## Access Points

After deployment:
- **Application**: http://localhost:8080
- **API**: http://localhost:8080/api/*
- **H2 Console**: http://localhost:8080/h2-console

## API Endpoints

All API endpoints are prefixed with `/api`:
- GET `/api/buses` - Get all buses
- GET `/api/routes` - Get all routes
- GET `/api/schedules` - Get all schedules
- GET `/api/timetables` - Get all timetables
- GET `/api/users` - Get all users
- And respective POST, PUT, DELETE operations

## Troubleshooting

### Port Already in Use
If port 8080 is already in use:
1. Find the process using port 8080:
   ```bash
   netstat -ano | findstr :8080
   ```
2. Kill the process:
   ```bash
   taskkill /PID <PID> /F
   ```
3. Or change the port in `src/main/resources/application.properties`:
   ```properties
   server.port=9090
   ```

### Build Issues
- Ensure Node.js and npm are installed (for frontend build)
- The `frontend-maven-plugin` will download Node.js if not available
- Clean the build cache: `mvn clean`

### Frontend Not Loading
- Ensure the frontend build completed successfully
- Check that `src/main/resources/static/` contains the built files
- Clear your browser cache and reload
