# Публикация на GitHub Pages с новой версией для автообновления.
# Запуск:  powershell -ExecutionPolicy Bypass -File publish.ps1 "Что поменялось"
param([string]$Message = "Обновление")
$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot
$git = (Get-Command git -ErrorAction SilentlyContinue).Source
if (-not $git) { $git = 'C:\Program Files\Git\cmd\git.exe' }

$ver  = Get-Date -Format 'yyyyMMdd-HHmmss'
$utf8 = New-Object Text.UTF8Encoding $false
$path = Join-Path $PSScriptRoot 'index.html'
$html = [IO.File]::ReadAllText($path)
$new  = [regex]::Replace($html, "const APP_VER='[^']*';", "const APP_VER='$ver';")
if ($new -eq $html) { throw "Не нашёл строку const APP_VER в index.html" }
[IO.File]::WriteAllText($path, $new, $utf8)
[IO.File]::WriteAllText((Join-Path $PSScriptRoot 'version.json'), "{`"v`":`"$ver`"}`n", $utf8)

& $git add -A
& $git commit -q -m "$Message ($ver)"
& $git push -q
Write-Host "Опубликовано, версия $ver. Сайт обновится примерно через минуту."
