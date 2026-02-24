param(
  [string]$DB_HOST = 'localhost',
  [string]$DB_USER = 'root',
  [string]$DB_PASS = 'your_password',
  [string]$DB_NAME = 'DBMS_PROJECT',
  [string]$PORT = '5000',
  [string]$JWT_SECRET = 'your_jwt_secret'
)

# Activate venv if present
$venv = Join-Path $PSScriptRoot 'venv\Scripts\Activate.ps1'
if (Test-Path $venv) {
  Write-Host "Activating virtual environment..."
  . $venv
} else {
  Write-Warning "Virtual environment not found at $venv. Run .\create_venv.ps1 first."
}

# If a .env file exists in the project root, load it into the session first
$envPath = Join-Path $PSScriptRoot '.env'
if (Test-Path $envPath) {
  Write-Host "Loading environment variables from .env"
  Get-Content $envPath | ForEach-Object {
    if ($_ -and -not ($_ -match '^[\s#]')) {
      $pair = $_ -split '=', 2
      if ($pair.Count -eq 2) {
        $name = $pair[0].Trim()
        $value = $pair[1].Trim()
        if ($name) { [System.Environment]::SetEnvironmentVariable($name, $value, 'Process') }
      }
    }
  }
}

# Override or set environment variables from script parameters (parameters take precedence)
if ($DB_HOST) { $env:DB_HOST = $DB_HOST }
if ($DB_USER) { $env:DB_USER = $DB_USER }
if ($DB_PASS) { $env:DB_PASS = $DB_PASS }
if ($DB_NAME) { $env:DB_NAME = $DB_NAME }
if ($PORT) { $env:PORT = $PORT }
if ($JWT_SECRET) { $env:JWT_SECRET = $JWT_SECRET }

Write-Host "Starting app with DB_HOST=$($env:DB_HOST) DB_USER=$($env:DB_USER) DB_NAME=$($env:DB_NAME) PORT=$($env:PORT)"
python .\main.py
