# Install Python 3.12 (if needed) and pandas for TE on Windows.
# Default project folder: C:\APP DEV 1
$ErrorActionPreference = 'Stop'
$projectRoot = 'C:\APP DEV 1'

New-Item -ItemType Directory -Force -Path $projectRoot | Out-Null

function Refresh-Path {
    $env:Path = [System.Environment]::GetEnvironmentVariable('Path', 'Machine') + ';' +
        [System.Environment]::GetEnvironmentVariable('Path', 'User')
}

function Test-Python {
    try {
        & py -3.12 -c "import sys; print(sys.version.split()[0])" 2>$null
        return $true
    } catch {
        return $false
    }
}

if (-not (Test-Python)) {
    if (-not (Get-Command winget -ErrorAction SilentlyContinue)) {
        throw "Python is not installed and winget was not found. Download Python from https://www.python.org/downloads/ , check 'Add python.exe to PATH', then re-run this script."
    }
    Write-Host 'Installing Python 3.12 with winget...'
    winget install --id Python.Python.3.12 --exact --accept-package-agreements --accept-source-agreements
    Refresh-Path
    if (-not (Test-Python)) {
        throw 'Python 3.12 is still not available. Close this window, open a new PowerShell, and re-run this script.'
    }
}

$venvPython = Join-Path $projectRoot '.venv\Scripts\python.exe'
if (-not (Test-Path -LiteralPath $venvPython)) {
    Write-Host "Creating virtual environment in $projectRoot\.venv"
    py -3.12 -m venv (Join-Path $projectRoot '.venv')
}

& $venvPython -m pip install --upgrade pip
$req = Join-Path $PSScriptRoot '..\requirements.txt'
if (Test-Path -LiteralPath $req) {
    & $venvPython -m pip install -r $req
} else {
    & $venvPython -m pip install pandas==3.0.5
}

& $venvPython -c "import pandas as pd; print('OK python', __import__('sys').version.split()[0], 'pandas', pd.__version__)"
Write-Host "Done. Project folder: $projectRoot"
