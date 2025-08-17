@echo off
title Rubik's Cube Solver Launcher
color 0A
echo.
echo ========================================
echo    🎲 RUBIK'S CUBE SOLVER LAUNCHER 🎲
echo ========================================
echo.

:: Get the directory where this batch file is located
set "PROJECT_ROOT=%~dp0"
echo 📁 Project Root: %PROJECT_ROOT%

:: Check if virtual environment exists
if not exist "%PROJECT_ROOT%backend\venv\Scripts\activate.bat" (
    echo ❌ Virtual environment not found at: %PROJECT_ROOT%backend\venv\
    echo    Please make sure your virtual environment is set up correctly.
    pause
    exit /b 1
)

:: Check if frontend folder exists
if not exist "%PROJECT_ROOT%frontend\" (
    echo ❌ Frontend folder not found at: %PROJECT_ROOT%frontend\
    echo    Please check your project structure.
    pause
    exit /b 1
)

echo.
echo [1/4] 🐍 Starting Flask Backend with Virtual Environment...
echo ----------------------------------------

:: Start Backend - Activate venv and run app.py
start "Flask Backend - Rubik's Cube Solver" cmd /k "cd /d "%PROJECT_ROOT%backend" && venv\Scripts\activate && echo ✅ Virtual Environment Activated && echo 🚀 Starting Flask Server... && python app.py"

echo ✅ Backend terminal opened
echo ⏳ Waiting 4 seconds for backend to initialize...
timeout /t 4 /nobreak >nul

echo.
echo [2/4] ⚛️ Starting React Frontend...
echo ----------------------------------------

:: Start Frontend - Navigate to frontend folder and run npm start
start "React Frontend - Rubik's Cube Solver" cmd /k "cd /d "%PROJECT_ROOT%frontend" && echo 🚀 Starting React Development Server... && npm start"

echo ✅ Frontend terminal opened
echo ⏳ Waiting 8 seconds for React server to start...
timeout /t 8 /nobreak >nul

echo.
echo [3/4] 🌐 Opening Browser...
echo ----------------------------------------

:: Open browser to the application
start "" "http://localhost:3000"

echo.
echo [4/4] ✅ LAUNCH COMPLETE!
echo ========================================
echo 🎯 Application Status:
echo    • Backend (Flask):  http://localhost:5000
echo    • Frontend (React): http://localhost:3000
echo    • Browser opened automatically
echo.
echo 📋 To stop the application:
echo    • Close both terminal windows
echo    • Or press Ctrl+C in each terminal
echo.
echo ========================================
echo.
echo 🎲 Happy Cube Solving! 🎲
echo.
echo Press any key to close this launcher window...
pause >nul