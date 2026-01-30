@echo off
title Bus Transport Management System

echo ================================================
echo    BUS TRANSPORT MANAGEMENT SYSTEM
echo    Starting Application...
echo ================================================
echo.

REM Kill any existing processes on ports 8080 and 3000
echo Cleaning up existing processes...
for /f "tokens=5" %%a in ('netstat -aon ^| find ":8080" ^| find "LISTENING"') do taskkill /F /PID %%a 2>nul
for /f "tokens=5" %%a in ('netstat -aon ^| find ":3000" ^| find "LISTENING"') do taskkill /F /PID %%a 2>nul
timeout /t 2 >nul

echo.
echo ================================================
echo Starting Backend (Spring Boot)...
echo ================================================
start "Backend - Spring Boot" cmd /k "cd /d %~dp0 && echo Starting Spring Boot Backend... && mvnw.cmd spring-boot:run"

REM Wait for backend to start
echo Waiting 15 seconds for backend to initialize...
timeout /t 15 >nul

echo.
echo ================================================
echo Starting Frontend (React)...
echo ================================================
start "Frontend - React" cmd /k "cd /d %~dp0frontend && echo Starting React Frontend... && npm start"

echo.
echo ================================================
echo    APPLICATION STARTED SUCCESSFULLY!
echo ================================================
echo.
echo   Backend API: http://localhost:8080/api
echo   Frontend UI: http://localhost:3000
echo   H2 Console:  http://localhost:8080/h2-console
echo.
echo   H2 Database Credentials:
echo   - JDBC URL: jdbc:h2:mem:bustransport
echo   - Username: sa
echo   - Password: (leave blank)
echo.
echo ================================================
echo   Press any key to open the application...
echo ================================================
pause >nul

start http://localhost:3000

exit
