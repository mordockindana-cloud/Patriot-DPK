# Карта 50 заданий

Обозначения:

- ✅ — реализовано и проверено запуском;
- 🟢 — реализовано, артефакт в репозитории;
- 📄 — конфиг/сниппет/документ без запуска (iOS, внешние сервисы);
- ⏳ — не выполнено, причина указана.

## Блок 1. Версии и конфликты

| № | Задание | Артефакт | Статус |
|---|---|---|---|
| 1 | Конфликт `intl` 0.18 / 0.19 | `labs/cases/case_intl/` (лог + фикс) | ✅ |
| 2 | Пре-релиз `9.0.0-alpha.1` | `labs/01_semver/prerelease.yaml` | 📄 |
| 3 | Аудит уязвимостей | `docs/SECURITY.md` (osv-scanner) | 📄 |
| 4 | Откат `dio` | `labs/cases/downgrade/` (5.11.1 → 5.0.0) | ✅ |
| 5 | `--enforce-lockfile` в CI | `ci/workflows/ci.yml` | 🟢 |
| 6 | Дубли `http`/`dio` | `docs/SECURITY.md` (команда + вывод) | 📄 |
| 7 | Null-safety режим | `docs/SECURITY.md` (опция удалена) | 📄 |
| 8 | Секция `platforms:` | `labs/01_semver/platforms.yaml` | 📄 |
| 9 | `--analyze-size` | см. `docs/ENVIRONMENT.md`, §«Размер сборки» | ⏳ |
| 10 | Адаптер `shared_preferences` | `app/lib/data/settings_service.dart` | 🟢 |

## Блок 2. Монорепозиторий и Git

| № | Задание | Артефакт | Статус |
|---|---|---|---|
| 11 | Монорепозиторий | `app/` + `packages/*` | ✅ |
| 12 | `ui_kit` → `core_utils` | `packages/ui_kit/pubspec.yaml` | ✅ |
| 13 | Git по SSH | `labs/02_sources/monorepo_git.yaml` | 📄 |
| 14 | Melos | `melos.yaml` + `dart run melos bootstrap` (6 пакетов) | ✅ |
| 15 | `publish --dry-run` | `packages/internal_widgets` (0 warnings) | ✅ |
| 16 | `.pubignore` | `packages/core_utils/.pubignore` | 🟢 |
| 17 | README / CHANGELOG / LICENSE | `packages/*` | 🟢 |
| 18 | Скрипт подъёма версий | `ci/scripts/bump_all_versions.ps1` | 🟢 |
| 19 | `example/` | `packages/internal_widgets/example` | 🟢 |
| 20 | Конфликт Git-ref | `labs/cases/git_conflict/` (ошибка + override) | ✅ |

## Блок 3. Кодогенерация

| № | Задание | Артефакт | Статус |
|---|---|---|---|
| 21 | Freezed | `app/lib/models/user.freezed.dart` | ✅ |
| 22 | auto_route | `labs/cases/codegen_stack/lib/app_router.gr.dart` | ✅ |
| 23 | flutter_gen | `labs/cases/codegen_stack/lib/gen/assets.gen.dart` | ✅ |
| 24 | `generate_for` | `app/build.yaml` | ✅ |
| 25 | Retrofit | `labs/cases/codegen_stack/lib/api.g.dart` | ✅ |
| 26 | injectable | `labs/cases/codegen_stack/lib/injection.config.dart` | ✅ |
| 27 | Drift | `labs/cases/codegen_stack/lib/database.g.dart` | ✅ |
| 28 | Замеры | `labs/04_codegen/README.md` | ✅ |
| 29 | Конфликт `*.g.dart` | `labs/04_codegen/README.md` | 📄 |
| 30 | Проверка в PR | `ci/scripts/check_generated.ps1` | ✅ |

## Блок 4. Нативные плагины

| № | Задание | Артефакт | Статус |
|---|---|---|---|
| 31 | `checkDebugAarMetadata` | `labs/05_native/README.md` | 📄 |
| 32 | MultiDex | `app/android/app/build.gradle.kts` | 🟢 |
| 33 | Сброс CocoaPods | `ci/scripts/ios_reset_pods.sh` | 🟢 |
| 34 | Google Maps | `labs/05_native/maps_keys.md` | 📄 |
| 35 | Версия Kotlin | `app/android/settings.gradle.kts` (2.4.20) | 🟢 |
| 36 | Static frameworks | `app/ios/Podfile` | 🟢 |
| 37 | `UIBackgroundModes` | `app/ios/Runner/Info.plist` | 🟢 |
| 38 | `kIsWeb` guard | `app/lib/app/platform_info.dart` | ✅ |
| 39 | Firebase | `labs/05_native/firebase_setup.md` | 📄 |
| 40 | Gradle Plugins DSL | `app/android/settings.gradle.kts` | 🟢 |

## Блок 5. Безопасность, лицензии, CI

| № | Задание | Артефакт | Статус |
|---|---|---|---|
| 41 | `showLicensePage` | `app/lib/screens/licenses_screen.dart` | ✅ |
| 42 | `flutter_oss_licenses` | `docs/oss_licenses.json`, 140 записей | ✅ |
| 43 | Проверка GPL | `docs/LICENSES.md` (команда) | 📄 |
| 44 | Кэш `.pub-cache` | `ci/workflows/ci.yml` | 🟢 |
| 45 | `PUB_TOKEN` | `docs/SECURITY.md` | 📄 |
| 46 | Typosquatting | `docs/SECURITY.md` | 📄 |
| 47 | `pub get --offline` | проверено на `app` | ✅ |
| 48 | `--mode=null-safety` | `docs/SECURITY.md` (удалено в Dart 3.14) | 📄 |
| 49 | Dependabot | `ci/dependabot.yml` | 🟢 |
| 50 | Стресс-тест | 4 path-пакета + Freezed + json + geolocator + 2 набора overrides | ✅ |

## Итог

| Категория | Количество |
|---|---|
| ✅ проверено запуском | 21 |
| 🟢 реализовано | 14 |
| 📄 конфиг/документ | 14 |
| ⏳ заблокировано окружением | 1 |

## Почему задание 9 не выполнено

`--analyze-size` поддерживается только для apk/ios/windows (для web флага нет).

| Попытка | Результат |
|---|---|
| `flutter build web --analyze-size` | флаг не поддерживается |
| `flutter build windows --analyze-size` | `Building with plugins requires symlink support. Please enable Developer Mode` |
| `flutter build apk --analyze-size` | Gradle wrapper не скачался (SSL) + лицензии Android SDK не приняты |

Нужно: включить Developer Mode (симлинки) или настроить Android SDK
(`cmdline-tools` + `flutter doctor --android-licenses`) и стабильный доступ к
`services.gradle.org`.
