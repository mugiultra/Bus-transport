# Bus Transport Scheduling and Timetable Management System

A comprehensive full-stack application for managing bus transport operations with real-time scheduling and timetable management.

## 🚍 Features

### Backend (Spring Boot)
- **Bus Management**: Add, update, delete, and view bus information
- **Route Management**: Define routes with source, destination, and stops
- **Schedule Management**: Create and manage bus schedules
- **Timetable Management**: Track actual vs scheduled timings
- **User Management**: Manage system users with roles
- **Admin Dashboard**: View system statistics and reports
- **H2 Database**: In-memory database for quick setup
- **RESTful APIs**: Complete CRUD operations for all modules

### Frontend (React)
- **Animated Background**: Bus animation with moving road and city silhouette
- **Glass-morphism UI**: Modern glass-card design for all modules
- **Responsive Design**: Works on desktop and mobile devices
- **Module Icons**: Visual representation for each module
- **Real-time CRUD**: Create, Read, Update, Delete operations
- **Smart Navigation**: Easy access to all modules

## 🛠 Tech Stack

### Backend
- Java 17
- Spring Boot 4.0.2
- Spring Data JPA
- H2 Database
- Maven

### Frontend
- React 18
- React Router DOM
- Axios
- CSS3 (Glass-morphism)

## 📋 Prerequisites

- Java 17 or higher
- Node.js 14+ and npm
- Maven (included via mvnw wrapper)

## 🚀 Quick Start

### Option 1: Auto-Start (Windows)

Simply double-click `start-app.bat` to start both backend and frontend automatically.

### Option 2: Manual Start

**Backend:**
```bash
# Navigate to project root
cd demo

# Run Spring Boot
mvnw spring-boot:run
# or
./mvnw spring-boot:run
```

**Frontend:**
```bash
# Navigate to frontend directory
cd frontend

# Install dependencies (first time only)
npm install

# Start React app
npm start
```

## 🌐 Access Points

- **Frontend Application**: http://localhost:3000
- **Backend API**: http://localhost:8080/api
- **H2 Database Console**: http://localhost:8080/h2-console
  - JDBC URL: `jdbc:h2:mem:bustransport`
  - Username: `sa`
  - Password: (leave blank)

## 📦 API Endpoints

### Bus Management
- GET `/api/buses` - Get all buses
- GET `/api/buses/{id}` - Get bus by ID
- POST `/api/buses` - Create new bus
- PUT `/api/buses/{id}` - Update bus
- DELETE `/api/buses/{id}` - Delete bus

### Route Management
- GET `/api/routes` - Get all routes
- GET `/api/routes/{id}` - Get route by ID
- POST `/api/routes` - Create new route
- PUT `/api/routes/{id}` - Update route
- DELETE `/api/routes/{id}` - Delete route

### Schedule Management
- GET `/api/schedules` - Get all schedules
- GET `/api/schedules/{id}` - Get schedule by ID
- POST `/api/schedules` - Create new schedule
- PUT `/api/schedules/{id}` - Update schedule
- DELETE `/api/schedules/{id}` - Delete schedule

### Timetable Management
- GET `/api/timetables` - Get all timetables
- GET `/api/timetables/{id}` - Get timetable by ID
- POST `/api/timetables` - Create new timetable
- PUT `/api/timetables/{id}` - Update timetable
- DELETE `/api/timetables/{id}` - Delete timetable

### User Management
- GET `/api/users` - Get all users
- GET `/api/users/{id}` - Get user by ID
- POST `/api/users` - Create new user
- PUT `/api/users/{id}` - Update user
- DELETE `/api/users/{id}` - Delete user

## 🎨 UI Features

- **Animated Bus**: Continuously moving bus on the road
- **Lane Markings**: Animated road markings for motion effect
- **City Silhouette**: Buildings in the background
- **Glass Cards**: Modern glassmorphism design
- **Responsive Tables**: Data display with full CRUD operations
- **Form Validation**: Client-side validation for all forms

## 📁 Project Structure

```
demo/
├── src/
│   ├── main/
│   │   ├── java/com/example/demo/
│   │   │   ├── config/          # Security and CORS configuration
│   │   │   ├── controller/      # REST controllers
│   │   │   ├── model/           # Entity classes
│   │   │   ├── repository/      # JPA repositories
│   │   │   └── service/         # Business logic
│   │   └── resources/
│   │       └── application.properties
├── frontend/
│   ├── public/
│   ├── src/
│   │   ├── components/         # React components
│   │   ├── services/           # API services
│   │   ├── App.css            # Styles with animations
│   │   └── App.js             # Main app with routing
│   └── package.json
├── start-app.bat              # Auto-start script
└── pom.xml
```

## 🎯 Usage

1. Start the application using `start-app.bat` or manually
2. Navigate to http://localhost:3000
3. Use the navigation bar to access different modules:
   - **Home**: Overview of all modules
   - **Buses**: Manage bus fleet
   - **Routes**: Define and manage routes
   - **Schedules**: Create bus schedules
   - **Timetables**: Track daily operations
   - **Admin**: View system statistics
   - **Users**: Manage system users

4. Perform CRUD operations:
   - Click "Add New" button to create records
   - Click "Edit" to modify existing records
   - Click "Delete" to remove records

## 🔒 Default Configuration

- Backend runs on port 8080
- Frontend runs on port 3000
- CORS enabled for http://localhost:3000
- Spring Security disabled for easy testing
- H2 in-memory database (data resets on restart)

## 🐛 Troubleshooting

**Port already in use:**
- Backend: Change `server.port` in `application.properties`
- Frontend: Set PORT environment variable before `npm start`

**Cannot connect to backend:**
- Ensure backend is running on port 8080
- Check CORS settings in SecurityConfig.java

**Database connection issues:**
- H2 console: http://localhost:8080/h2-console
- Use JDBC URL: `jdbc:h2:mem:bustransport`

## 📝 License

This project is for educational purposes.

## 👥 Contributors

Your Name - Initial work

## 🙏 Acknowledgments

- Spring Boot team for the excellent framework
- React team for the amazing library
- All open-source contributors
