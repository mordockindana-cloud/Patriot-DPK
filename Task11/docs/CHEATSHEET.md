# Шпаргалка по Pub

## Основные команды

| Команда | Что делает |
|---|---|
| `flutter pub get` | ставит строго по `pubspec.lock` |
| `flutter pub upgrade` | обновляет в рамках `pubspec.yaml` |
| `flutter pub upgrade --major-versions` | поднимает MAJOR прямо в `pubspec.yaml` |
| `flutter pub downgrade` | откатывает к минимальным допустимым версиям |
| `flutter pub outdated` | таблица устаревших пакетов |
| `flutter pub deps --style=compact` | дерево зависимостей |
| `flutter pub get --enforce-lockfile` | падает, если lock не совпадает (CI) |
| `flutter pub get --offline` | только из локального кэша |
| `dart pub cache clean` | очистка кэша |
| `dart pub token add <url>` | токен для приватного реестра |
| `dart pub publish --dry-run` | проверка пакета перед публикацией |

## Семантика `pub outdated`

| Столбец | Значение |
|---|---|
| `Current` | что стоит сейчас в `pubspec.lock` |
| `Upgradable` | максимум, разрешённый текущим `pubspec.yaml` |
| `Resolvable` | максимум, который можно получить, поправив ограничения |
| `Latest` | последняя версия на pub.dev |

## Версии

```yaml
foo: 1.2.3          # ровно 1.2.3
foo: ^1.2.3         # >=1.2.3 <2.0.0
foo: ^0.2.3         # >=0.2.3 <0.3.0 (до 1.0.0 MINOR ломающий)
foo: ">=1.0.0 <1.5.0"
foo: any            # антипаттерн
```

## Кодогенерация

```powershell
dart run build_runner build            # один прогон
dart run build_runner watch            # отслеживание изменений
dart run build_runner clean            # очистка кэша
```

`--delete-conflicting-outputs` в build_runner 2.17 удалён.

## Монорепозиторий

```powershell
$env:Path = "D:\flutter\bin;$env:Path"   # Dart 3.14
dart run melos bootstrap                 # pub get во всех пакетах
dart run melos exec -- flutter test      # тесты во всех пакетах
```

## Источники пакетов

```yaml
dependencies:
  local_pkg:
    path: ../packages/local_pkg

  git_pkg:
    git:
      url: https://github.com/org/repo.git
      ref: v1.4.0          # тег, ветка или SHA
      path: packages/git_pkg

  private_pkg:
    hosted:
      name: private_pkg
      url: https://pub.internal-company.ru
    version: ^2.0.0
```

## Диагностика

```powershell
flutter pub deps --style=compact        # кто от кого зависит
flutter pub outdated                    # что устарело
dart pub cache repair                   # перекачать битые пакеты
git -C .pub-cache diff                  # проверка локальных патчей
```

## Частые ошибки

| Сообщение | Причина |
|---|---|
| `version solving failed` | несовместимые ограничения в графе |
| `doesn't support null safety` | пакет для Dart 2.x |
| `Failed to decode data using encoding 'utf-8'` | файл пакета не в UTF-8 |
| `no LICENSE file` при publish | отсутствует `LICENSE` |
