# TE

Django API + React (Vite) app.

## Run on a new Windows PC (`C:\APP DEV 1`)

### 1. Install Python and Node

Open **PowerShell**:

```powershell
winget install --id Python.Python.3.12 --exact --accept-package-agreements --accept-source-agreements
winget install --id OpenJS.NodeJS.LTS --accept-package-agreements --accept-source-agreements
```

Close PowerShell and open a **new** PowerShell window.

### 2. Put this project in `C:\APP DEV 1`

If Git is installed:

```powershell
New-Item -ItemType Directory -Force -Path "C:\APP DEV 1" | Out-Null
Set-Location "C:\APP DEV 1"
git clone https://github.com/brendantmccann-code/TE.git TE
Set-Location TE
```

If Git is not installed, download the ZIP from GitHub, unzip it, and move the folder to `C:\APP DEV 1\TE`.

### 3. Install dependencies

```powershell
Set-Location "C:\APP DEV 1\TE"
py -3.12 -m venv .venv
.\.venv\Scripts\python.exe -m pip install --upgrade pip
.\.venv\Scripts\python.exe -m pip install -r requirements.txt
Set-Location frontend
npm install
Set-Location ..
```

### 4. Start both servers (two PowerShell windows)

Backend:

```powershell
Set-Location "C:\APP DEV 1\TE"
.\.venv\Scripts\python.exe backend\manage.py migrate
.\.venv\Scripts\python.exe backend\manage.py runserver 127.0.0.1:8000
```

Frontend:

```powershell
Set-Location "C:\APP DEV 1\TE\frontend"
npm run dev
```

Open http://127.0.0.1:5173 . The page should show `{"status": "ok", "service": "TE API"}`.

## Project layout

- `backend/` — Django 5.2, Django REST Framework, `/api/health/` and `/api/sample/`
- `frontend/` — React 19 + Vite, proxies `/api` to Django
- `requirements.txt` — Python packages, including pandas
