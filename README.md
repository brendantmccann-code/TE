# TE

Python 3.12 and pandas for the TE project.

## New Windows PC (`C:\APP DEV 1`)

Open **PowerShell** and run:

```powershell
winget install --id Python.Python.3.12 --exact --accept-package-agreements --accept-source-agreements
```

Close PowerShell, open a **new** PowerShell window, then run:

```powershell
New-Item -ItemType Directory -Force -Path "C:\APP DEV 1" | Out-Null
Set-Location "C:\APP DEV 1"
py -3.12 -m venv .venv
.\.venv\Scripts\python.exe -m pip install --upgrade pip
.\.venv\Scripts\python.exe -m pip install pandas==3.0.5
.\.venv\Scripts\python.exe -c "import pandas as pd; print('OK', pd.__version__)"
```

If `winget` is missing, install Python from https://www.python.org/downloads/ and tick **Add python.exe to PATH**, then run the second block.

## This repository

```bash
python -m pip install -r requirements.txt
```
