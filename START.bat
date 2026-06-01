@echo off
title Sawt Al-Midan
cd /d "%~dp0"

echo ============================================
echo   صوت الميدان - Starting...
echo ============================================
echo.

where node >nul 2>&1
if errorlevel 1 (
  echo ERROR: Install Node.js from https://nodejs.org
  pause
  exit /b 1
)

if not exist "node_modules\" (
  echo Installing packages...
  call npm install
  if errorlevel 1 pause & exit /b 1
)

echo [1/4] Stopping old servers...
for /f "tokens=5" %%a in ('netstat -ano ^| findstr ":3100" ^| findstr "LISTENING"') do taskkill /PID %%a /F >nul 2>&1
timeout /t 2 /nobreak >nul

echo [2/4] Cleaning cache...
if exist ".next" rmdir /s /q ".next" 2>nul
if exist "node_modules\.cache" rmdir /s /q "node_modules\.cache" 2>nul

echo [3/4] Starting website (wait 15-30 seconds)...
start "Sawt Al-Midan Server" cmd /k "cd /d "%~dp0" && npm run dev"

echo [4/4] Opening browser...
timeout /t 8 /nobreak >nul
start "" "http://localhost:3100"

echo.
echo ============================================
echo   Website: http://localhost:3100
echo   Login:   http://localhost:3100/login
echo.
echo   Keep the black "Server" window OPEN.
echo   Close it to stop the website.
echo ============================================
echo.
pause
