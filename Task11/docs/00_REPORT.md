# Отчёт по практической работе №11

**Студент:** ______________________
**Группа:** ______________________
**Дата:** ______________________

## 1. Окружение

Flutter 3.50.1 (Dart 3.14), Windows 11. Проект размещён на `D:`, кэш Pub —
в `D:\pub-cache`: на системном диске `C:` не осталось свободного места.
Полный список ограничений — `docs/ENVIRONMENT.md`.

```text
Flutter 3.50.1 • channel stable
Dart 3.14 (из Flutter SDK)
```

## 2. Тема 1. Категории зависимостей и SemVer

### 2.1 Сделано

- `app/pubspec.yaml`: `dependencies`, `dev_dependencies`, `dependency_overrides`
  (в `labs/cases`).
- `labs/01_semver/pubspec_pin_exact.yaml` — точная фиксация `2.1.2`.
- `labs/01_semver/pubspec_bad_any.yaml` — антипаттерн `any`.
- `labs/01_semver/prerelease.yaml` — `9.0.0-alpha.1`.

### 2.2 Разбор диапазонов

| Запись | Эквивалент | Допустимо | Не допустимо |
|---|---|---|---|
| `^2.1.0` | `>=2.1.0 <3.0.0` | 2.1.0 … 2.9.9 | 3.0.0 |
| `^0.4.5` | `>=0.4.5 <0.5.0` | 0.4.5 … 0.4.9 | 0.5.0 |
| `>=1.0.0 <=1.5.0` | явный интервал | 1.0.0 … 1.5.0 | 1.5.1 |

Проверка не на словах: экран «Тема 1 · SemVer» использует `pub_semver`
и вычисляет `VersionConstraint.allows()` для каждой версии.

### 2.3 Почему `build_runner` в `dev_dependencies`

Он нужен только при разработке и в CI: генерирует код до компиляции,
в рантайме не вызывается. В `dependencies` он попал бы в релизный граф,
увеличил размер и создал бы конфликты по `build`/`analyzer`.

### 2.4 Риск `any`

Разрешает любую будущую MAJOR-версию. `pub get` на другой машине поставит
другую версию, сборка перестанет быть воспроизводимой.

## 3. Тема 2. Источники пакетов

| Пакет | Источник | Артефакт |
|---|---|---|
| `core_utils`, `my_math`, `ui_kit`, `api_client` | path | `app/pubspec.yaml` |
| `core_utils` внутри `ui_kit` | path `../core_utils` | `packages/ui_kit/pubspec.yaml` |
| `remote_analytics` | git по тегу `v1.0.0` | `labs/cases/git_source` |
| ветка, SHA, hosted | git / hosted | `labs/02_sources/*.yaml` |

Живая проверка Git-пакета:

```text
+ remote_analytics 1.0.0 from git D:\lab_git_pkg.git at 695640
[v1.0.0] app_open
```

Скрипт создания локального Git-источника: `ci/scripts/setup_git_package.ps1`.

## 4. Тема 3. Конфликты и `pubspec.lock`

### 4.1 Конфликт `intl`

```text
Because every version of pkg_new from path depends on intl ^0.19.0 and every
version of pkg_old from path depends on intl ^0.18.0, pkg_new from path is
incompatible with pkg_old from path.
So, because case_intl depends on both pkg_old from path and pkg_new from path,
version solving failed.
```

Решение — `dependency_overrides: intl: ^0.19.0`; Pub помечает версию `(overridden)`.
Полный лог: `labs/cases/case_intl/RESULT.md`.

### 4.2 Конфликт Git-ref

Два модуля требуют один репозиторий по разным ref — Pub считает это разными
источниками. Лог и фикс: `labs/cases/git_conflict/RESULT.md`.

### 4.3 `pub upgrade` / `pub downgrade`

`dio: ">=5.0.0 <6.0.0"` → `upgrade` даёт 5.11.1, `downgrade` даёт 5.0.0
(`labs/cases/downgrade/RESULT.md`).

### 4.4 `pubspec.lock`

- `Current` — версия в lock, `Upgradable` — максимум по манифесту,
  `Resolvable` — максимум после правки ограничений, `Latest` — последняя на pub.dev.
- `sha256` — хеш архива, защита от подмены пакета на зеркале.

## 5. Тема 4. Кодогенерация

### 5.1 Приложение

| Генератор | Аннотация | Результат |
|---|---|---|
| `json_serializable` | `@JsonSerializable()` | `product.g.dart`, ключ `created_at` |
| `freezed` | `@freezed` | `user.freezed.dart`, `copyWith`, `==` |

`app/build.yaml`:

```yaml
targets:
  $default:
    builders:
      json_serializable:
        generate_for:
          - lib/models/**.dart
        options:
          field_rename: snake
          explicit_to_json: true
```

### 5.2 Изолированный пакет `labs/cases/codegen_stack`

| Задание | Пакет | Файл |
|---|---|---|
| 22 | `auto_route` | `lib/app_router.gr.dart` |
| 23 | `flutter_gen_runner` | `lib/gen/assets.gen.dart` |
| 25 | `retrofit` | `lib/api.g.dart` |
| 26 | `injectable` | `lib/injection.config.dart` |
| 27 | `drift` | `lib/database.g.dart` |

`flutter analyze` — 0 issues, `flutter test` — пройден, 24 сгенерированных файла.

### 5.3 Конфликт версий генераторов

`build_runner 2.17.1` требует `build 5.x`, генераторы — `build < 5`.
Поэтому в лаборатории используется `build_runner 2.16.1` + `build 4.0.11`.
Подробнее: `labs/04_codegen/README.md`.

### 5.4 Время генерации

| Прогон | Время |
|---|---|
| `app`, первый | 33 c |
| `app`, повторный | 2.6 c |
| `codegen_stack`, первый | 46 c |

## 6. Тема 5. Нативные плагины

### 6.1 Android

- `minSdk = 23`, `multiDexEnabled = true`.
- Kotlin `2.4.20`, plugins DSL в `settings.gradle.kts`.
- Разрешения геолокации и камеры в `AndroidManifest.xml`.

### 6.2 iOS (документально, Windows)

- `Podfile`: `platform :ios, '13.0'`, `use_frameworks! :linkage => :static`.
- `Info.plist`: `NSLocationWhenInUseUsageDescription`, `UIBackgroundModes`.

### 6.3 Guard по платформе

`app/lib/app/platform_info.dart` + `native_screen.dart`: `Geolocator`
вызывается только при `isMobileNative`, иначе выводится сообщение.

### 6.4 Проверки

| Команда | Результат |
|---|---|
| `flutter build web` | ok |
| `flutter build apk --debug` | не прошёл: Gradle wrapper SSL + лицензии SDK |
| `flutter build windows` | не прошёл: нет Developer Mode (симлинки) |

## 7. Блок заданий 1–50

Полная карта со ссылками: `docs/TASKS_MAP.md`.

| Категория | Количество |
|---|---|
| ✅ проверено запуском | 21 |
| 🟢 реализовано | 14 |
| 📄 конфиг/документ | 14 |
| ⏳ заблокировано окружением (задание 9) | 1 |

## 8. Журнал проблем

| Проблема | Причина | Решение |
|---|---|---|
| `os error 112` при `flutter create` | диск `C:` заполнен | проект на `D:`, `PUB_CACHE` на `D:` |
| `flutter/material.dart` deprecated | Flutter 3.50 вынес Material | импорт `material_ui` |
| `--delete-conflicting-outputs` игнорируется | удалён в build_runner 2.17 | флаг убран |
| `--mode=null-safety` не поддерживается | удалён в Dart 3.14 | `flutter pub outdated` |
| `version solving failed` (автогенераторы) | `build 5.x` против `build 4.x` | отдельный пакет с `build_runner 2.16` |
| Melos 8 не видит `melos.yaml` | нужен Dart-workspace | Melos 6 как dev-зависимость |
| Melos: SDK 3.13.7 | системный `dart` в PATH | `D:\flutter\bin` первым в PATH |
| `.ps1` не парсится | PowerShell 5.1 + UTF-8 без BOM | пересохранены с BOM |
| Git-пакет: `Failed to decode ... utf-8` | `Set-Content` в ANSI | запись через `UTF8Encoding($false)` |
| `publish --dry-run`: no LICENSE | обязательный файл | добавлен MIT LICENSE |
| `Mapping values are not allowed` | двоеточие в `description` | описание в кавычках |

## 9. Вывод

Система Pub проверена на реальных сценариях: диапазоны SemVer, четыре источника
пакетов, два вида конфликтов и два способа их снятия, кодогенерация пятью
независимыми генераторами, нативные конфигурации и аудит лицензий.
Главный практический вывод: ограничения версий живут не в одном пакете, а во
всём графе — обновление `build_runner` ломает совместимость с половиной
генераторов, а `dependency_overrides` снимает конфликт ценой нарушения
заявленных пакетом ограничений.
