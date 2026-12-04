param(
    [string]$App = "D:\flutter_dependency_lab\app",
    [string]$Out = "D:\flutter_dependency_lab\docs\licenses.json"
)

$ErrorActionPreference = "Stop"
Set-Location $App

$raw = flutter pub deps --json | Out-String
$graph = $raw | ConvertFrom-Json

$packages = $graph.packages | ForEach-Object {
    [pscustomobject]@{
        name    = $_.name
        version = $_.version
        kind    = $_.kind
        source  = $_.source
    }
}

$packages | ConvertTo-Json -Depth 4 | Set-Content -Path $Out -Encoding UTF8
Write-Host "Записано $($packages.Count) пакетов в $Out"

$direct = $packages | Where-Object { $_.kind -ne 'transitive' }
Write-Host "Прямых зависимостей: $($direct.Count)"

$suspicious = $packages | Where-Object { $_.name -match '^(gpl|agpl)' }
if ($suspicious) {
    Write-Warning "Проверьте лицензии: $($suspicious.name -join ', ')"
}

Write-Host "Полные тексты лицензий: dart pub global activate flutter_oss_licenses"
Write-Host "затем: dart run flutter_oss_licenses:generate"
