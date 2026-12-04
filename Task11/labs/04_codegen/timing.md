# Тема 4. Кодогенерация: что и как

## Связка пакетов

| Пакет | Секция | Роль |
|---|---|---|
| `json_annotation` | dependencies | только аннотация `@JsonSerializable()` |
| `json_serializable` | dev_dependencies | генератор `*.g.dart` |
| `build_runner` | dev_dependencies | запуск генераторов |

Модель: `app/lib/models/product.dart`.
Результат: `app/lib/models/product.g.dart` (в `.gitignore`, пересоздаётся).

## Настройка `app/build.yaml`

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

`generate_for` ограничивает сканирование папкой моделей (задание 24).
`field_rename: snake` даёт ключ `created_at` вместо `createdAt` (задание 2).

## Замеры

| Прогон | Время | Комментарий |
|---|---|---|
| первый `build` | 33 c | из них 29 c — компиляция builder'ов в AOT |
| повторный `build` | 2.6 c | инкрементально, 1 файл на входе |

Команды:

```powershell
dart run build_runner build
dart run build_runner watch
dart run build_runner clean
```

## Важное изменение build_runner 2.17

Флаг `--delete-conflicting-outputs` **удалён**. Если передать его, сборщик
выведет:

```text
These options have been removed and were ignored: --delete-conflicting-outputs
```

Конфликты выходных файлов теперь решаются иначе, флаг не нужен.
