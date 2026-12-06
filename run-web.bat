@echo off
setlocal
cd /d "%~dp0"

if exist ".venv\Scripts\python.exe" goto venv_ready
echo [setup] Creating virtual environment...
where python >nul 2>nul
if errorlevel 1 goto no_python
python -m venv .venv
if errorlevel 1 goto setup_failed

:venv_ready
".venv\Scripts\python.exe" -c "import fastapi, uvicorn, multipart" >nul 2>nul
if not errorlevel 1 goto start_server
echo [setup] Installing dependencies...
".venv\Scripts\python.exe" -m pip install -r requirements.txt
if errorlevel 1 goto setup_failed

:start_server
".venv\Scripts\python.exe" -m studio.web %*
if errorlevel 1 pause
exit /b %errorlevel%

:no_python
echo [error] Python was not found. Install Python 3.10 or newer and try again.
pause
exit /b 1

:setup_failed
echo [error] Setup failed. Check your internet connection and try again.
pause
exit /b 1
