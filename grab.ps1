# Скачать все посты публичного аккаунта Instagram.
#
# Использование:
#   .\grab.ps1 <username>                 # cookies берутся из cookies.txt
#   .\grab.ps1 <username> -Browser firefox # cookies читаются прямо из браузера
#
# Примеры:
#   .\grab.ps1 nasa
#   .\grab.ps1 https://www.instagram.com/nasa/ -Browser chrome
param(
    [Parameter(Mandatory = $true)][string]$User,
    [string]$Browser
)

$ErrorActionPreference = "Stop"
$env:PYTHONUTF8 = 1
$root = $PSScriptRoot
$conf = Join-Path $root "gallery-dl.conf"

# Достаём чистый username из ссылки или @handle
$u = $User.TrimStart('@').Trim('/').Split('/')[-1]

$args = @("--config", $conf)
if ($Browser) {
    $args += @("--cookies-from-browser", $Browser)
} elseif (-not (Test-Path (Join-Path $root "cookies.txt"))) {
    Write-Host "Нет cookies.txt и не указан -Browser." -ForegroundColor Yellow
    Write-Host "Создай cookies.txt (см. README) или запусти с -Browser firefox|chrome|edge" -ForegroundColor Yellow
    exit 1
}

python -m gallery_dl @args "https://www.instagram.com/$u/"
