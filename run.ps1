$ErrorActionPreference = "Stop"

# Run from project root (script directory)
$ProjectRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $ProjectRoot

# Try to make console UTF-8 to avoid UnicodeEncodeError on emojis
try { chcp 65001 | Out-Null } catch {}
try {
  [Console]::OutputEncoding = [System.Text.UTF8Encoding]::new($false)
  [Console]::InputEncoding  = [System.Text.UTF8Encoding]::new($false)
} catch {}

$VenvPython = Join-Path $ProjectRoot ".venv\Scripts\python.exe"
if (-not (Test-Path $VenvPython)) {
  Write-Host "❌ Не найден интерпретатор venv: $VenvPython"
  Write-Host "Создайте venv и установите зависимости:"
  Write-Host "  python -m venv .venv"
  Write-Host "  .\.venv\Scripts\pip.exe install -r requirements.txt"
  exit 1
}

Write-Host "▶ Запуск бота из: $ProjectRoot"
Write-Host "▶ Python: $VenvPython"

& $VenvPython ".\main.py"
