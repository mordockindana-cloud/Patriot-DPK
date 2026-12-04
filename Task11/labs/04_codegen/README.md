# Тема 4. Кодогенерация: что реализовано

## Основное приложение (`app/`)

| Генератор | Файл | Результат |
|---|---|---|
| `json_serializable` | `lib/models/product.dart` | `product.g.dart`, ключ `created_at` |
| `freezed` | `lib/models/user.dart` | `user.freezed.dart`, `copyWith`, `==` |

`app/build.yaml` ограничивает сканирование `lib/models/**.dart` и включает
`field_rename: snake`.

## Изолированный пакет `labs/cases/codegen_stack/`

Все остальные генераторы работают вместе, отдельным пакетом:

| Задание | Пакет | Сгенерированный файл |
|---|---|---|
| 22 auto_route | `auto_route` + `auto_route_generator` | `lib/app_router.gr.dart` |
| 23 flutter_gen | `flutter_gen_runner` | `lib/gen/assets.gen.dart` |
| 25 retrofit | `retrofit` + `retrofit_generator` | `lib/api.g.dart` |
| 26 injectable | `injectable` + `injectable_generator` | `lib/injection.config.dart` |
| 27 drift | `drift` + `drift_dev` | `lib/database.g.dart` |

Проверено: `flutter analyze` — 0 issues, `flutter test` — 1 тест, `build_runner`
пишет 24 выхода.

### Почему отдельным пакетом, а не в `app/`

Генераторы требуют `build < 5.0.0`, а `build_runner 2.17.1` в приложении
перешёл на `build 5.x`. Pub выдаёт конфликт:

```text
Because dependency_demo_app depends on both build_runner ^2.17.1 and
auto_route_generator any, version solving failed.
```

В отдельном пакете Pub сам выбрал совместимый набор:

```text
build_runner 2.16.1
build 4.0.11
auto_route_generator 10.6.0
flutter_gen_runner 5.15.0
```

Это ровно тот случай, ради которого существует `dependency_overrides`, но здесь
он не помогает: ограничения лежат в разных мажорных ветках `build`.
Единственные рабочие пути — изолировать пакет (сделано) или откатить
`build_runner` во всём репозитории.

## Конфликт в `*.g.dart` при слиянии веток (задание 29)

Порядок действий:

```powershell
git checkout --theirs lib/models/product.g.dart
dart run build_runner build
```

Здесь генераты закоммичены, поэтому конфликт при слиянии реально возможен.
Альтернатива — держать `*.g.dart` в `.gitignore`, тогда конфликтов нет,
но результат генерации не виден без запуска `build_runner`.

## Проверка актуальности генерации (задание 30)

```powershell
ci\scripts\check_generated.ps1
```

## Замеры

| Прогон | Время |
|---|---|
| `app`, первый `build` | 33 c (29 c — AOT-компиляция builder'ов) |
| `app`, повторный `build` | 2.6 c |
| `codegen_stack`, первый `build` | 46 c, 24 выхода |
