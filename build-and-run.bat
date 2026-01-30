@echo off
title Bus Transport Management System - Single Port Build

echo ================================================
echo    BUS TRANSPORT MANAGEMENT SYSTEM
echo    Building and Starting (Single Port: 8080)
echo ================================================
echo.

REM Check if Maven is available
where mvn >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo Maven is not installed or not in PATH
    echo Please install Maven and add it to your PATH
    pause
    exit /b 1
)

echo [1/1] Building frontend and backend...
echo This will:
echo   - Build the React frontend
echo   - Copy frontend files to backend resources
echo   - Build the Spring Boot backend
echo   - Start the application on port 8080
echo.

call mvn clean package -DskipTests

if %ERRORLEVEL% EQU 0 (
    echo.
    echo ================================================
    echo    BUILD SUCCESSFUL!
    echo ================================================
    echo.
    echo Starting application on http://localhost:8080
    echo.
    
    REM Run the JAR file
    java -jar target/demo-0.0.1-SNAPSHOT.jar
) else (
    echo.
    echo ================================================
    echo    BUILD FAILED!
    echo ================================================
    echo.
    pause
    exit /b 1
)
