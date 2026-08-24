# Install Python, Node, Django, and React deps for TE on Windows.
$ErrorActionPreference = 'Stop'
$repoRoot = Split-Path -Parent $PSScriptRoot
if (-not (Test-Path -LiteralPath (Join-Path $repoRoot 'requirements.txt'))) {
    throw "Run this script from the TE repo (scripts\\setup-windows.ps1). Repo root not found: $repoRoot"
}

function Refresh-Path {
    $env:Path = [System.Environment]::GetEnvironmentVariable('Path', 'Machine') + ';' +
        [System.Environment]::GetEnvironmentVariable('Path', 'User')
}

function Test-Python {
    try {
        & py -3.12 -c "import sys; print(sys.version.split()[0])" | Out-Null
        return $true
    } catch {
        return $false
    }
}

function Test-Node {
    return [bool](Get-Command node -ErrorAction SilentlyContinue)
}

if (-not (Get-Command winget -ErrorAction SilentlyContinue)) {
    if (-not (Test-Python) -or -not (Test-Node)) {
        throw "winget not found. Install Python 3.12 from https://www.python.org/downloads/ (tick Add python.exe to PATH) and Node LTS from https://nodejs.org/ then re-run this script."
    }
}

if (-not (Test-Python)) {
    Write-Host 'Installing Python 3.12 with winget...'
    winget install --id Python.Python.3.12 --exact --accept-package-agreements --accept-source-agreements
    Refresh-Path
    if (-not (Test-Python)) {
        throw 'Python 3.12 is still not available. Close this window, open a new PowerShell, and re-run this script.'
    }
}

if (-not (Test-Node)) {
    Write-Host 'Installing Node.js LTS with winget...'
    winget install --id OpenJS.NodeJS.LTS --accept-package-agreements --accept-source-agreements
    Refresh-Path
    if (-not (Test-Node)) {
        throw 'Node.js is still not available. Close this window, open a new PowerShell, and re-run this script.'
    }
}

$venvPython = Join-Path $repoRoot '.venv\Scripts\python.exe'
if (-not (Test-Path -LiteralPath $venvPython)) {
    Write-Host "Creating virtual environment in $repoRoot\.venv"
    py -3.12 -m venv (Join-Path $repoRoot '.venv')
}

& $venvPython -m pip install --upgrade pip
& $venvPython -m pip install -r (Join-Path $repoRoot 'requirements.txt')
& $venvPython (Join-Path $repoRoot 'backend\manage.py') migrate --noinput

Set-Location (Join-Path $repoRoot 'frontend')
npm install

Write-Host 'Done. Start backend: .\.venv\Scripts\python.exe backend\manage.py runserver 127.0.0.1:8000'
Write-Host 'Start frontend: cd frontend; npm run dev'
