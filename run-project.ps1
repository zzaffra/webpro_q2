# MelodySchedule - Complete Automated Deployment
# Run this script to automatically set up and start the project

$projectPath = "C:\Users\lenovo\OneDrive\Documents\WebPro\EF234301_WebPro_-Q2_5025231310_Nadya-Zafira"
$tomcatVersion = "9.0.78"
$tomcatUrl = "https://archive.apache.org/dist/tomcat/tomcat-9/v$tomcatVersion/bin/apache-tomcat-$tomcatVersion-windows-x64.zip"

# Colors for output
$colors = @{
    Success = 'Green'
    Error = 'Red'
    Warning = 'Yellow'
    Info = 'Cyan'
    Step = 'Magenta'
}

function Write-Step {
    param([string]$Message, [int]$Number)
    Write-Host "[STEP $Number] $Message" -ForegroundColor $colors['Step']
}

function Write-Success {
    param([string]$Message)
    Write-Host "[OK] $Message" -ForegroundColor $colors['Success']
}

function Write-Error-Custom {
    param([string]$Message)
    Write-Host "[ERROR] $Message" -ForegroundColor $colors['Error']
}

function Write-Info {
    param([string]$Message)
    Write-Host "      $Message" -ForegroundColor $colors['Info']
}

# Banner
Clear-Host
Write-Host ""
Write-Host "========================================" -ForegroundColor $colors['Info']
Write-Host "   MelodySchedule - Automated Setup   " -ForegroundColor $colors['Info']
Write-Host "========================================" -ForegroundColor $colors['Info']
Write-Host ""

# Step 1: Check Java
Write-Step "Checking Java installation" 1
try {
    $javaVersion = & java -version 2>&1 | Select-Object -First 1
    Write-Success "Java is installed"
    Write-Info "$javaVersion"
} catch {
    Write-Error-Custom "Java not found. Please install Java JDK first."
    Write-Host ""
    exit 1
}

Write-Host ""

# Step 2: Check/Download Tomcat
Write-Step "Checking Apache Tomcat installation" 2
$tomcatPath = Get-ChildItem "C:\apache-tomcat*" -Directory -ErrorAction SilentlyContinue | Select-Object -First 1 -ExpandProperty FullName

if (-not $tomcatPath) {
    Write-Info "Tomcat not found. Will download and extract..."
    
    $tomcatZip = "$projectPath\tomcat.zip"
    
    # Download Tomcat if not already present
    if (-not (Test-Path $tomcatZip)) {
        Write-Info "Downloading Apache Tomcat $tomcatVersion..."
        try {
            [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
            Invoke-WebRequest -Uri $tomcatUrl -OutFile $tomcatZip -ErrorAction Stop
            Write-Success "Tomcat downloaded successfully"
        } catch {
            Write-Error-Custom "Failed to download Tomcat: $_"
            Write-Host ""
            exit 1
        }
    } else {
        Write-Info "Tomcat zip file already exists at $tomcatZip"
    }
    
    # Extract Tomcat
    Write-Info "Extracting Tomcat to C:\..."
    try {
        Expand-Archive -Path $tomcatZip -DestinationPath "C:\" -Force -ErrorAction Stop
        $tomcatPath = Get-ChildItem "C:\apache-tomcat*" -Directory -ErrorAction SilentlyContinue | Select-Object -First 1 -ExpandProperty FullName
        Write-Success "Tomcat extracted successfully"
        Write-Info "Location: $tomcatPath"
    } catch {
        Write-Error-Custom "Failed to extract Tomcat: $_"
        Write-Host ""
        exit 1
    }
} else {
    Write-Success "Tomcat already installed"
    Write-Info "Location: $tomcatPath"
}

Write-Host ""

# Step 3: Compile Java Classes
Write-Step "Compiling Java classes" 3
$classesPath = "$projectPath\WEB-INF\classes"

try {
    Push-Location $classesPath
    Write-Info "Compiling all Java files..."
    
    $compileOutput = & javac -encoding UTF-8 *.java 2>&1
    
    if ($LASTEXITCODE -ne 0) {
        Write-Error-Custom "Compilation had issues:"
        $compileOutput | ForEach-Object { Write-Host "   $_" -ForegroundColor $colors['Error'] }
    }
    
    $classFiles = @(Get-ChildItem *.class -ErrorAction SilentlyContinue)
    if ($classFiles.Count -eq 5) {
        Write-Success "All 5 Java classes compiled successfully"
        $classFiles | ForEach-Object { Write-Info $_.Name }
    } else {
        Write-Error-Custom "Expected 5 class files, found $($classFiles.Count)"
        $classFiles | ForEach-Object { Write-Info $_.Name }
    }
    
    Pop-Location
} catch {
    Write-Error-Custom "Compilation failed: $_"
    Write-Host ""
    exit 1
}

Write-Host ""

# Step 4: Deploy to Tomcat
Write-Step "Deploying project to Tomcat" 4
$deployPath = "$tomcatPath\webapps\melodyscheduler"

try {
    Write-Info "Creating deployment directory: $deployPath"
    New-Item -ItemType Directory -Path $deployPath -Force | Out-Null
    
    Write-Info "Copying project files..."
    
    # Copy files and folders
    Get-ChildItem $projectPath -ErrorAction SilentlyContinue | Where-Object { $_.Name -ne "tomcat.zip" -and $_.Name -ne ".git" } | ForEach-Object {
        if ($_.PSIsContainer) {
            Write-Info "  Copying folder: $($_.Name)"
            Copy-Item -Path $_.FullName -Destination "$deployPath\$($_.Name)" -Recurse -Force
        } else {
            Write-Info "  Copying file: $($_.Name)"
            Copy-Item -Path $_.FullName -Destination $deployPath -Force
        }
    }
    
    Write-Success "Project deployed successfully"
    Write-Info "Deployment path: $deployPath"
} catch {
    Write-Error-Custom "Deployment failed: $_"
    Write-Host ""
    exit 1
}

Write-Host ""

# Step 5: Start Tomcat
Write-Step "Starting Apache Tomcat" 5

try {
    $startupBat = "$tomcatPath\bin\startup.bat"
    if (-not (Test-Path $startupBat)) {
        Write-Error-Custom "startup.bat not found at: $startupBat"
        Write-Host ""
        exit 1
    }
    
    Write-Info "Launching Tomcat server..."
    Start-Process $startupBat -WindowStyle Minimized
    
    Write-Success "Tomcat startup initiated"
    Write-Info "Waiting 10 seconds for server to start..."
    
    for ($i = 10; $i -gt 0; $i--) {
        Write-Host -NoNewline "`rCountdown: $i seconds  " -ForegroundColor $colors['Info']
        Start-Sleep -Seconds 1
    }
    Write-Host ""
    
} catch {
    Write-Error-Custom "Failed to start Tomcat: $_"
    Write-Host ""
    exit 1
}

# Final Summary
Write-Host ""
Write-Host "========================================" -ForegroundColor $colors['Success']
Write-Host "   SETUP COMPLETE - Ready to Use!     " -ForegroundColor $colors['Success']
Write-Host "========================================" -ForegroundColor $colors['Success']
Write-Host ""

Write-Host "Website URL:" -ForegroundColor $colors['Success']
Write-Host "   http://localhost:8080/melodyscheduler/" -ForegroundColor $colors['Info']
Write-Host ""

Write-Host "Demo Login Credentials:" -ForegroundColor $colors['Success']
Write-Host "   Email:    demo@melody.com" -ForegroundColor $colors['Info']
Write-Host "   Password: demo123" -ForegroundColor $colors['Info']
Write-Host ""

Write-Host "Features Available:" -ForegroundColor $colors['Success']
Write-Host "   - User registration and authentication" -ForegroundColor $colors['Info']
Write-Host "   - Create and manage playlists (CRUD)" -ForegroundColor $colors['Info']
Write-Host "   - Add songs with Spotify integration (CRUD)" -ForegroundColor $colors['Info']
Write-Host "   - Create daily schedules and tasks (CRUD)" -ForegroundColor $colors['Info']
Write-Host "   - Manage your user profile (CRUD)" -ForegroundColor $colors['Info']
Write-Host "   - View combined statistics and dashboard" -ForegroundColor $colors['Info']
Write-Host ""

Write-Host "To Stop Tomcat Later:" -ForegroundColor $colors['Warning']
Write-Host "   cd $tomcatPath\bin" -ForegroundColor $colors['Info']
Write-Host "   shutdown.bat" -ForegroundColor $colors['Info']
Write-Host ""

Write-Host "Opening browser in 3 seconds..." -ForegroundColor $colors['Warning']
Start-Sleep -Seconds 3

try {
    Start-Process "http://localhost:8080/melodyscheduler/"
    Write-Success "Browser opened successfully"
} catch {
    Write-Host "Please open this URL manually: http://localhost:8080/melodyscheduler/" -ForegroundColor $colors['Warning']
}

Write-Host ""
Write-Host "Ready to code and deploy!" -ForegroundColor $colors['Success']
Write-Host ""
