# Лицензии зависимостей

## Что сгенерировано

| Файл | Инструмент | Содержимое |
|---|---|---|
| `docs/licenses.json` | `ci/scripts/audit_licenses.ps1` | 117 пакетов графа: имя, версия, тип, источник |
| `docs/oss_licenses.json` | `flutter_oss_licenses --json` | 140 записей с полными текстами лицензий |

Второй файл весит 1.7 МБ, поэтому он в `.gitignore` и пересоздаётся командой:

```powershell
cd app
dart run flutter_oss_licenses:generate --json -o ../docs/oss_licenses.json
```

## Экран лицензий в приложении

`app/lib/screens/licenses_screen.dart`:

- `LicenseRegistry.addLicense` — добавляет кастомную запись (`lab_assets`);
- `showLicensePage` — собирает лицензии всего графа зависимостей.

## Проверка на GPL / AGPL

```powershell
$json = Get-Content docs\oss_licenses.json -Raw | ConvertFrom-Json
$json | Where-Object { $_.licenses -match 'GNU (AFFERO )?GENERAL PUBLIC' } |
    Select-Object name, version
```

В текущем графе копилефтных лицензий нет.

## Ограничения

- Полный аудит уязвимостей требует внешнего сканера (`osv-scanner`, Dependabot) —
  в Pub такой команды нет.
- `docs/oss_licenses.json` отражает только пакеты из `pubspec.lock`;
  транзитивные лицензии на нативный код (Gradle, CocoaPods) он не видит.
