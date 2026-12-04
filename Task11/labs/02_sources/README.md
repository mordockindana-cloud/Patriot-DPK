# Тема 2. Источники пакетов

| Файл / папка | Источник |
|---|---|
| `git_branch.yaml` | ветка `feature/dark-theme` |
| `git_sha.yaml` | фиксация по 40-символьному SHA-1 |
| `monorepo_git.yaml` | вложенный пакет в Git-монорепозитории (`path:`) |
| `git_local_file.yaml` | локальный bare-репозиторий, офлайн-вариант |
| `hosted_artifactory.yaml` | приватный реестр |
| `../cases/git_source/` | **рабочий** Git-пакет по тегу |
| `../cases/git_conflict/` | **рабочий** конфликт двух Git-ref |

## Живые зависимости в приложении

`app/pubspec.yaml` подключает четыре локальных пакета по `path`:
`core_utils`, `my_math`, `ui_kit`, `api_client`.
`packages/ui_kit` в свою очередь зависит от `core_utils` по `../core_utils`.

## Локальный Git-источник

```powershell
ci\scripts\setup_git_package.ps1
```

Скрипт создаёт:

- `D:\lab_git_pkg_src` — рабочий репозиторий пакета `remote_analytics`;
- тег `v1.0.0` и ветку `feature/dark-theme`;
- `D:\lab_git_pkg.git` — bare-репозиторий.

Проверка:

```powershell
cd labs\cases\git_source
dart pub get
dart run bin/demo.dart
```

Реальный вывод:

```text
+ remote_analytics 1.0.0 from git D:\lab_git_pkg.git at 695640
[v1.0.0] app_open
```

## Подводный камень: кодировка файлов в Git-пакете

Первая версия скрипта писала `pubspec.yaml` через `Set-Content` в ANSI,
кириллица в `description` давала байты cp1251, и Pub падал:

```text
Failed to decode data using encoding 'utf-8', path = '...\.\pubspec.yaml'
```

Исправлено: файлы пишутся через `[System.IO.File]::WriteAllText` с
`UTF8Encoding($false)` — UTF-8 без BOM.

## Приватный реестр

```powershell
dart pub token add https://pub.internal-company.ru
```
