# TE

Django API + React (Vite) app.

## Run on a new Windows PC (`F:\APP DEV 3`)

### 1. Install Python and Node

Open **PowerShell**:

```powershell
winget install --id Python.Python.3.12 --exact --accept-package-agreements --accept-source-agreements
winget install --id OpenJS.NodeJS.LTS --accept-package-agreements --accept-source-agreements
```

Close PowerShell and open a **new** PowerShell window.

### 2. Put this project in `F:\APP DEV 3`

If Git is installed:

```powershell
New-Item -ItemType Directory -Force -Path "F:\APP DEV 3" | Out-Null
Set-Location "F:\APP DEV 3"
git clone https://github.com/brendantmccann-code/TE.git TE
Set-Location TE
git checkout cursor/add-python-pandas-6603
```

If Git is not installed, download the ZIP from https://github.com/brendantmccann-code/TE/archive/refs/heads/cursor/add-python-pandas-6603.zip , unzip it, and move the folder to `F:\APP DEV 3\TE`.

### 3. Install dependencies

```powershell
Set-Location "F:\APP DEV 3\TE"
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
Set-Location "F:\APP DEV 3\TE"
.\.venv\Scripts\python.exe backend\manage.py migrate
.\.venv\Scripts\python.exe backend\manage.py runserver 127.0.0.1:8000
```

Frontend:

```powershell
Set-Location "F:\APP DEV 3\TE\frontend"
npm run dev
```

Open http://127.0.0.1:5173 . The page should show `{"status": "ok", "service": "TE API"}`.

## Project layout

- `backend/` — Django 5.2, Django REST Framework, `/api/health/` and `/api/sample/`
- `frontend/` — React 19 + Vite, proxies `/api` to Django
- `requirements.txt` — Python packages, including pandas
