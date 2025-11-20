@echo off
echo ========================================
echo MelodySchedule - JSP Application Setup
echo ========================================
echo.

REM Check if Java is installed
where javac >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] Java JDK not found!
    echo.
    echo Please install Java JDK 8 or higher from:
    echo https://www.oracle.com/java/technologies/downloads/
    echo.
    echo After installation, add Java to your PATH:
    echo 1. Search "Environment Variables" in Windows
    echo 2. Edit System Environment Variables
    echo 3. Add Java bin folder to PATH (e.g., C:\Program Files\Java\jdk-XX\bin)
    echo.
    pause
    exit /b 1
)

echo [OK] Java JDK found!
echo.

REM Compile Java classes
echo Compiling Java classes...
cd WEB-INF\classes
javac -encoding UTF-8 *.java

if %errorlevel% neq 0 (
    echo [ERROR] Compilation failed!
    pause
    exit /b 1
)

echo [OK] Compilation successful!
echo.

REM List compiled files
echo Compiled class files:
dir /b *.class

echo.
echo ========================================
echo Setup Complete!
echo ========================================
echo.
echo Next steps:
echo 1. Download Apache Tomcat from: https://tomcat.apache.org/download-90.cgi
echo 2. Extract Tomcat to a folder (e.g., C:\apache-tomcat-9.0.XX)
echo 3. Copy this entire project folder to: tomcat\webapps\melodyscheduler\
echo 4. Start Tomcat: cd tomcat\bin; startup.bat
echo 5. Open browser: http://localhost:8080/melodyscheduler/
echo.
echo Login with demo account:
echo   Email: demo@melody.com
echo   Password: demo123
echo.
pause
