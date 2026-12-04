# Окружение и найденные ограничения

| Параметр | Значение |
|---|---|
| ОС | Windows 11, 25H2, build 26200 |
| Flutter | 3.50.1 stable, `D:\flutter` |
| Dart (Flutter SDK) | 3.14 |
| Dart (системный, в PATH) | 3.13.7, `D:\dart-sdk` |
| Git | `C:\Program Files\Git` |
| CocoaPods | нет (Windows) |
| Chrome | не найден |
| Android SDK | 36.0.0, но без `cmdline-tools`, лицензии не приняты |
| Свободно на C: | 0 ГБ |
| Свободно на D: | 127 ГБ |

## Обязательные переменные

```powershell
$env:PUB_CACHE = "D:\pub-cache"
$env:GRADLE_USER_HOME = "D:\gradle-home"
```

## Ограничения и обходы

### 1. Диск C: заполнен

`flutter create` падал с `os error 112`. Проект целиком на `D:`,
кэш Pub тоже (`PUB_CACHE`).

### 2. Две версии Dart

`dart` в PATH — системный 3.13.7, Flutter использует 3.14.
Melos вызывает `dart pub get`, поэтому падал:

```text
Because core_utils requires SDK version ^3.14.0, version solving failed.
The current Dart SDK version is 3.13.7.
```

Решение: в пользовательском `PATH` `D:\flutter\bin` поставлен **перед**
`D:\dart-sdk\bin`. Проверка:

```powershell
where.exe dart      # первым должен быть D:\flutter\bin\dart
dart --version      # Dart SDK version: 3.14.0
```

Уже открытые терминалы и IDE держат старый `PATH` — их нужно перезапустить.
Быстрый обход без перезапуска:

```powershell
D:\flutter\bin\dart.bat pub get
```

### 3. Melos 8 против Melos 6

Melos 8 требует полноценный Dart-workspace (корневой `pubspec.yaml`
с `workspace:`). Оставлена структура из методички (`melos.yaml`), поэтому
используется Melos 6.3.3 **как локальная зависимость** корневого `pubspec.yaml`:

```yaml
dev_dependencies:
  melos: ^6.3.3
```

```powershell
dart run melos bootstrap
```

### 4. `build_runner 2.17` несовместим с генераторами

`build_runner 2.17.1` требует `build 5.x`, а `auto_route_generator`,
`retrofit_generator`, `injectable_generator`, `flutter_gen_runner`, `drift_dev`
работают с `build < 5`. Отсюда:

- `app/` — новый стек: `json_serializable 6.15` + `freezed 4`, `build_runner 2.17`;
- `labs/cases/codegen_stack/` — `build_runner 2.16.1`, `build 4.0.11` и остальные
  генераторы.

### 5. Developer Mode и симлинки

`flutter build windows` требует симлинков:

```text
Building with plugins requires symlink support.
Please enable Developer Mode in your system settings.
```

### 6. Gradle wrapper

`flutter build apk` не смог скачать Gradle:

```text
Download ... ConnectException / SSL handshake
Gradle task assembleRelease failed with exit code 1
```

### 7. PowerShell 5.1 и кодировка `.ps1`

Скрипты с кириллицей без BOM ломаются:

```text
Терминатор отсутствует в строке
```

Все `.ps1` в `ci/scripts` сохранены в UTF-8 **с BOM**.

### 8. Pubspec и двоеточие в описании

`description: Стек: auto_route, ...` — невалидный YAML
(`Mapping values are not allowed here`). Описание с двоеточием нужно
брать в кавычки.

### 9. Git-пакет и UTF-8

Файлы в Git-пакете пишутся в UTF-8 без BOM, иначе Pub падает:

```text
Failed to decode data using encoding 'utf-8'
```

### 10. Flutter 3.50 и Material

`package:flutter/material.dart` помечен deprecated, Material вынесен в
`material_ui`. Весь код использует:

```dart
import 'package:material_ui/material_ui.dart';
```

### 11. Удалённые флаги

| Флаг | Статус |
|---|---|
| `build_runner build --delete-conflicting-outputs` | удалён в 2.17, игнорируется |
| `pub outdated --mode=null-safety` | удалён в Dart 3.14 |
| `pub publish --dry-run` без `LICENSE` | ошибка, добавлен LICENSE |

## Размер сборки (задание 9)

`--analyze-size` есть только у apk/ios/windows. Все три варианта
заблокированы окружением (см. пункты 5 и 6), поэтому задание отмечено ⏳.
