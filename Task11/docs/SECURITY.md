# Безопасность и лицензии зависимостей

## Проверка известных уязвимостей (задание 3)

```powershell
flutter pub outdated
dart pub global activate osv_scanner
osv-scanner --lockfile app\pubspec.lock
```

`dart pub audit` в текущем SDK не существует — это распространённая ошибка
в методичках. Рабочие варианты: `osv-scanner`, `dependabot`, `snyk`.

## Пустое ограничение версии (задание 7)

Команда проверки:

```powershell
dart pub outdated --mode=null-safety
```

В Dart 3.14 опция **удалена**:

```text
The `--mode=null-safety` option is no longer supported.
Consider using the Dart 2.19 sdk to migrate to null safety.
```

Актуально: `flutter pub outdated` — колонка `Resolvable` показывает,
что можно поднять без ломки графа.

## Дублирующиеся библиотеки (задание 6)

```powershell
flutter pub deps --style=compact | Select-String "http |dio"
```

Два HTTP-клиента одновременно — лишний вес и два набора настроек таймаутов.
В проекте используется только `dio`.

## Копилефтные лицензии (задание 43)

Скрипт `ci/scripts/audit_licenses.ps1` выгружает 117 пакетов графа в
`docs/licenses.json`. Для полного текста лицензий:

```powershell
dart pub global activate flutter_oss_licenses
cd app
dart run flutter_oss_licenses:generate
```

Запрещённые в коммерческом ПО: GPL-2.0, GPL-3.0, AGPL-3.0.
Проверка: `flutter_oss_licenses` → поиск по `GNU GENERAL PUBLIC LICENSE`.

## Токен приватного реестра в CI (задание 45)

```yaml
- name: Pub token
  run: dart pub token add https://pub.internal-company.ru --env-var PUB_TOKEN
  env:
    PUB_TOKEN: ${{ secrets.PUB_TOKEN }}
```

Токен не попадает в лог: `--env-var` читает значение из окружения.

## Typosquatting (задание 46)

Чек-лист перед добавлением пакета:

1. Совпадает ли имя посимвольно с документацией библиотеки.
2. Есть ли verified publisher на pub.dev.
3. Дата первой публикации и число версий.
4. Совпадают ли ссылки на репозиторий и homepage.
5. Нет ли «двойников» с одной изменённой буквой (`providar`, `dlo`, `intel`).

## Supply chain: `integrity` в `pubspec.lock`

```yaml
flutter_lints:
  dependency: "direct dev"
  description:
    name: flutter_lints
    sha256: "..."
    url: "https://pub.dev"
  source: hosted
  version: "6.0.0"
```

`sha256` — хеш архива. Если сервер или зеркало подменят содержимое пакета
при той же версии, `pub get` завершится ошибкой целостности.
