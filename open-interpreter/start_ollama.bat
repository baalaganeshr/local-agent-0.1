@echo off
REM Startup script for Open Interpreter with Ollama

echo ====================================
echo Open Interpreter + Ollama Setup
echo ====================================
echo.

REM Check if Ollama is installed
where ollama >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] Ollama is not installed!
    echo.
    echo Please install Ollama from: https://ollama.ai
    echo After installation, run: ollama pull llama3.2
    echo.
    pause
    exit /b 1
)

echo [1/3] Checking Ollama installation... OK
echo.

REM Check if Ollama is running
curl -s http://localhost:11434/api/tags >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo [2/3] Starting Ollama service...
    start /B ollama serve
    timeout /t 3 /nobreak >nul
    echo Ollama is now running in the background
) else (
    echo [2/3] Ollama is already running... OK
)
echo.

REM List available models
echo [3/3] Available models:
ollama list
echo.

echo ====================================
echo Setup Complete!
echo ====================================
echo.
echo You can now run:
echo   python organize_computer.py
echo.
echo Or use the terminal command:
echo   interpreter --api_base "http://localhost:11434/v1" --model "ollama/llama3.2"
echo.
pause
