param(
    [string]$Work = "D:\lab_git_pkg_src",
    [string]$Bare = "D:\lab_git_pkg.git"
)

$ErrorActionPreference = "Stop"
$utf8 = New-Object System.Text.UTF8Encoding($false)

function Write-Utf8([string]$Path, [string]$Text) {
    [System.IO.File]::WriteAllText($Path, $Text, $utf8)
}

if (Test-Path $Work) { Remove-Item -Recurse -Force $Work }
New-Item -ItemType Directory -Force -Path "$Work\lib" | Out-Null

Write-Utf8 "$Work\pubspec.yaml" @'
name: remote_analytics
description: Educational package fetched over git.
version: 1.0.0

environment:
  sdk: ^3.14.0
'@

Write-Utf8 "$Work\lib\remote_analytics.dart" @'
library;

String track(String event) => '[v1.0.0] $event';
'@

git -C $Work init -b main | Out-Null
git -C $Work add .
git -C $Work -c user.email=lab@example.com -c user.name=Lab commit -m "init v1.0.0" | Out-Null
git -C $Work tag v1.0.0

git -C $Work checkout -b feature/dark-theme | Out-Null
Write-Utf8 "$Work\lib\remote_analytics.dart" @'
library;

String track(String event) => '[dark-theme] $event';
'@
git -C $Work -c user.email=lab@example.com -c user.name=Lab commit -am "dark theme branch" | Out-Null

if (Test-Path $Bare) { Remove-Item -Recurse -Force $Bare }
git clone --bare $Work $Bare | Out-Null

Write-Host "Готово: $Bare"
git -C $Bare tag
git -C $Bare branch
