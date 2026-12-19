@echo off
setlocal
chcp 65001 >nul
cd /d "%~dp0"

where node >nul 2>nul
if errorlevel 1 (
  echo [Dijiang] Node.js not found. Please install Node.js 20 or newer.
  echo https://nodejs.org/
  pause
  exit /b 1
)

set "PORT=5173"
set "URL=http://127.0.0.1:%PORT%/"
echo [Dijiang] Starting local server at %URL%

rem Open the browser after a short delay so the server is ready.
start "" /b powershell -NoProfile -WindowStyle Hidden -Command "Start-Sleep -Milliseconds 1200; Start-Process 'http://127.0.0.1:5173/'"

node server.mjs
set "EXIT_CODE=%ERRORLEVEL%"
echo.
if not "%EXIT_CODE%"=="0" echo [Dijiang] Server exited with code %EXIT_CODE%.
echo [Dijiang] Server stopped. Press any key to close this window.
pause >nul
exit /b %EXIT_CODE%
