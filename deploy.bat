@echo off
echo ========================================
echo MelodySchedule - Web Deployment
echo ========================================
echo.

REM Check if Python is available
where python >nul 2>&1
if %errorlevel% equ 0 (
    echo [INFO] Python found! Starting development server...
    echo.
    echo Server will start at: http://localhost:8000
    echo Press Ctrl+C to stop the server
    echo.
    echo NOTE: This is for viewing the design only.
    echo For full functionality (CRUD operations), you need:
    echo - Java JDK installed
    echo - Apache Tomcat server
    echo.
    pause
    python -m http.server 8000
    exit /b 0
)

REM Check if Node.js is available
where node >nul 2>&1
if %errorlevel% equ 0 (
    echo [INFO] Node.js found! Starting development server...
    echo.
    where npx >nul 2>&1
    if %errorlevel% equ 0 (
        echo Server will start at: http://localhost:3000
        echo Press Ctrl+C to stop the server
        echo.
        pause
        npx http-server -p 3000
        exit /b 0
    )
)

REM No server available
echo [WARNING] No development server available!
echo.
echo To view the website design, you can:
echo.
echo Option 1 - Install Python (Recommended for quick preview):
echo   1. Download Python from: https://www.python.org/downloads/
echo   2. Install with "Add to PATH" checked
echo   3. Run this script again
echo.
echo Option 2 - Open in browser directly:
echo   1. Open index.jsp in your web browser
echo   2. Note: Dynamic features won't work without a server
echo.
echo Option 3 - Full JSP Deployment (For all features):
echo   1. Install Java JDK from: https://www.oracle.com/java/technologies/downloads/
echo   2. Download Apache Tomcat from: https://tomcat.apache.org/download-90.cgi
echo   3. Run setup.bat to compile Java classes
echo   4. Deploy to Tomcat webapps folder
echo.
pause
