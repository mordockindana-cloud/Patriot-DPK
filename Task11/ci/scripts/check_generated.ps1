param(
    [string]$App = "D:\flutter_dependency_lab\app"
)

$ErrorActionPreference = "Stop"
$dart = "D:\flutter\bin\dart.bat"

function Get-GeneratedHash {
    $files = Get-ChildItem "$App\lib" -Recurse -Include *.g.dart, *.freezed.dart, *.gr.dart -ErrorAction SilentlyContinue
    if (-not $files) { return "none" }
    $lines = $files | Sort-Object FullName | ForEach-Object { "$($_.FullName)|$($_.Length)" }
    return ($lines -join "`n")
}

$before = Get-GeneratedHash

Push-Location $App
try {
    & $dart run build_runner build 2>&1 | Out-Null
} finally {
    Pop-Location
}

$after = Get-GeneratedHash

if ($before -ne $after) {
    Write-Error "Сгенерированный код изменился: разработчик забыл запустить build_runner."
}
Write-Host "OK: генерация актуальна."
