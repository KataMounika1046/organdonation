param(
  [string]$venvName = "venv"
)

# Run from repository root (this script's folder)
Set-Location $PSScriptRoot

Write-Host "Creating virtual environment '$venvName'..."
python -m venv $venvName

$venvPython = Join-Path -Path $PSScriptRoot -ChildPath "$venvName\Scripts\python.exe"
if (-Not (Test-Path $venvPython)) {
    Write-Error "Python venv not created or python not found. Ensure Python is installed and on PATH."
    exit 1
}

Write-Host "Upgrading pip and installing requirements..."
& $venvPython -m pip install --upgrade pip
& $venvPython -m pip install -r requirements.txt

Write-Host ""
Write-Host "Done. To activate the venv manually run (PowerShell):"
Write-Host "  .\$venvName\Scripts\Activate.ps1"
Write-Host "Then run the app with:"
Write-Host "  python .\main.py"
