param()

$ErrorActionPreference = "Stop"

$root = Split-Path (Split-Path $PSScriptRoot -Parent) -Parent
$assets = Join-Path $root "assets"
$errors = New-Object System.Collections.Generic.List[string]

foreach ($name in @("banner", "avatar")) {
    foreach ($density in @("", "2.0x", "3.0x")) {
        $relative = if ($density) { "images\$density\$name.png" } else { "images\$name.png" }
        $path = Join-Path $assets $relative
        if (-not (Test-Path $path)) {
            $errors.Add("Нет файла плотности: $path")
        }
    }
}

Get-ChildItem (Join-Path $assets "images") -Recurse -File | ForEach-Object {
    if ($_.Length -gt 500KB) {
        $errors.Add("Файл больше 500 КБ: $($_.FullName) — $([math]::Round($_.Length / 1KB)) КБ")
    }
}

$hashes = @{}
Get-ChildItem $assets -Recurse -File | ForEach-Object {
    $hash = (Get-FileHash $_.FullName -Algorithm SHA256).Hash
    if ($hashes.ContainsKey($hash)) {
        $errors.Add("Дубликат: $($_.FullName) и $($hashes[$hash])")
    } else {
        $hashes[$hash] = $_.FullName
    }
}

Get-ChildItem (Join-Path $assets "data") -Filter *.json | ForEach-Object {
    try {
        Get-Content $_.FullName -Raw | ConvertFrom-Json | Out-Null
    } catch {
        $errors.Add("Невалидный JSON: $($_.FullName)")
    }
}

$fonts = @(
    "BrandSans-Light.ttf", "BrandSans-Regular.ttf", "BrandSans-Italic.ttf",
    "BrandSans-Bold.ttf", "BrandMono-Regular.ttf", "BrandMono-Bold.ttf"
)
foreach ($font in $fonts) {
    $path = Join-Path $assets (Join-Path "fonts" $font)
    if (-not (Test-Path $path)) {
        $errors.Add("Нет шрифта: $path")
    }
}

if ($errors.Count -gt 0) {
    $errors | ForEach-Object { Write-Host "FAIL: $_" -ForegroundColor Red }
    exit 1
}

$total = (Get-ChildItem $assets -Recurse -File | Measure-Object Length -Sum).Sum / 1MB
Write-Host ("OK: ассеты целостны, дубликатов нет, общий размер {0:N2} МБ" -f $total)
