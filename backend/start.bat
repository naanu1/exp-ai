@echo off
echo Stopping any existing backend on port 8000...
for /f "tokens=5" %%a in ('netstat -ano 2^>nul ^| findstr ":8000 "') do (
    taskkill /PID %%a /F >nul 2>&1
)
timeout /t 2 /nobreak >nul

echo Starting E-AI backend on port 8000...
cd /d "%~dp0"
venv\Scripts\uvicorn.exe main:app --host 0.0.0.0 --port 8000
