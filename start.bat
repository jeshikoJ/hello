@echo off
echo Starting Hotel New Born Server...
echo.

:: Check if node_modules exists, if not run npm install
IF NOT EXIST "node_modules\" (
    echo node_modules folder not found. Installing dependencies...
    call npm install
)

:: Start the server in the background
echo Starting Node.js server...
start /b cmd /c "npm run dev"

:: Wait a moment for the server to start
timeout /t 2 /nobreak > NUL

:: Open the browser
echo Opening website in your default browser...
start http://localhost:3000

echo.
echo Server is running! Press any key to stop it.
pause
:: Taskkill to kill node processes when closed
taskkill /f /im node.exe > NUL 2>&1
