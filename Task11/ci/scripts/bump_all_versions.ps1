param(
    [string]$Root = "D:\flutter_dependency_lab"
)

$ErrorActionPreference = "Stop"
$packages = Get-ChildItem "$Root\packages" -Directory | Where-Object { Test-Path "$($_.FullName)\pubspec.yaml" }

foreach ($pkg in $packages) {
    $file = Join-Path $pkg.FullName "pubspec.yaml"
    $text = Get-Content $file -Raw

    if ($text -match '(?m)^version:\s*(\d+)\.(\d+)\.(\d+)') {
        $major = $Matches[1]; $minor = $Matches[2]; $patch = [int]$Matches[3] + 1
        $new = "$major.$minor.$patch"
        $text = $text -replace '(?m)^version:\s*\d+\.\d+\.\d+', "version: $new"
        Set-Content -Path $file -Value $text -NoNewline
        Write-Host "$($pkg.Name): $major.$minor.$($patch - 1) -> $new"
    }
}
