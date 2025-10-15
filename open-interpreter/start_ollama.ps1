# PowerShell script to set up and run Open Interpreter with Ollama

Write-Host "====================================" -ForegroundColor Cyan
Write-Host "Open Interpreter + Ollama Setup" -ForegroundColor Cyan
Write-Host "====================================" -ForegroundColor Cyan
Write-Host ""

# Check if Ollama is installed
$ollamaInstalled = Get-Command ollama -ErrorAction SilentlyContinue
if (-not $ollamaInstalled) {
    Write-Host "[ERROR] Ollama is not installed!" -ForegroundColor Red
    Write-Host ""
    Write-Host "Please install Ollama from: https://ollama.ai" -ForegroundColor Yellow
    Write-Host "After installation, run: ollama pull llama3.2" -ForegroundColor Yellow
    Write-Host ""
    Read-Host "Press Enter to exit"
    exit 1
}

Write-Host "[1/4] Checking Ollama installation... " -NoNewline -ForegroundColor Green
Write-Host "OK" -ForegroundColor Green
Write-Host ""

# Check if Ollama is running
try {
    $response = Invoke-WebRequest -Uri "http://localhost:11434/api/tags" -UseBasicParsing -ErrorAction Stop
    Write-Host "[2/4] Ollama is already running... " -NoNewline -ForegroundColor Green
    Write-Host "OK" -ForegroundColor Green
} catch {
    Write-Host "[2/4] Starting Ollama service..." -ForegroundColor Yellow
    Start-Process -FilePath "ollama" -ArgumentList "serve" -WindowStyle Hidden
    Start-Sleep -Seconds 3
    Write-Host "Ollama is now running in the background" -ForegroundColor Green
}
Write-Host ""

# List available models
Write-Host "[3/4] Available Ollama models:" -ForegroundColor Green
ollama list
Write-Host ""

# Check if a model is available
$modelCheck = ollama list | Select-String "llama"
if (-not $modelCheck) {
    Write-Host "[WARNING] No llama models found!" -ForegroundColor Yellow
    Write-Host "Recommended: Run 'ollama pull llama3.2' to download a model" -ForegroundColor Yellow
    Write-Host ""
}

# Check if Open Interpreter is installed
Write-Host "[4/4] Checking Open Interpreter installation..." -ForegroundColor Green
$pipCheck = python -m pip show open-interpreter 2>$null
if (-not $pipCheck) {
    Write-Host "Open Interpreter not found. Installing..." -ForegroundColor Yellow
    python -m pip install open-interpreter
} else {
    Write-Host "Open Interpreter is installed" -ForegroundColor Green
}
Write-Host ""

Write-Host "====================================" -ForegroundColor Cyan
Write-Host "Setup Complete!" -ForegroundColor Green
Write-Host "====================================" -ForegroundColor Cyan
Write-Host ""

# Offer to start
Write-Host "How would you like to start?" -ForegroundColor Cyan
Write-Host "1. Run the Python script (organize_computer.py)" -ForegroundColor White
Write-Host "2. Run terminal command directly" -ForegroundColor White
Write-Host "3. Exit" -ForegroundColor White
Write-Host ""

$choice = Read-Host "Enter your choice (1-3)"

switch ($choice) {
    "1" {
        Write-Host ""
        Write-Host "Starting organize_computer.py..." -ForegroundColor Green
        python organize_computer.py
    }
    "2" {
        Write-Host ""
        Write-Host "Enter the model name (e.g., llama3.2, mistral, codellama):" -ForegroundColor Yellow
        $modelName = Read-Host
        if ([string]::IsNullOrWhiteSpace($modelName)) {
            $modelName = "llama3.2"
        }
        Write-Host ""
        Write-Host "Starting interpreter with model: $modelName" -ForegroundColor Green
        interpreter --api_base "http://localhost:11434/v1" --model "ollama/$modelName"
    }
    "3" {
        Write-Host "Goodbye!" -ForegroundColor Cyan
        exit 0
    }
    default {
        Write-Host "Invalid choice. Exiting..." -ForegroundColor Red
        exit 1
    }
}
