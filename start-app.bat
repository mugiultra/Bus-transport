@echo off
echo ================================================
echo Bus Transport Management System
echo Starting Backend and Frontend...
echo ================================================

REM Start Backend (Spring Boot)
echo.
echo Starting Spring Boot Backend on port 8080...
start "Backend Server" cmd /k "cd /d %~dp0 && mvnw.cmd spring-boot:run"

REM Wait a few seconds for backend to start
timeout /t 10

REM Start Frontend (React)
echo.
echo Starting React Frontend on port 3000...
start "Frontend Server" cmd /k "cd /d %~dp0frontend && npm start"

echo.
echo ================================================
echo Both servers are starting...
echo Backend: http://localhost:8080
echo Frontend: http://localhost:3000
echo H2 Console: http://localhost:8080/h2-console
echo ================================================
echo.
pause
