# Widgets Lab — практическая работа №13

Приложение по системе виджетов Flutter: три дерева, `StatelessWidget` и
`StatefulWidget`, жизненный цикл `State`, `BuildContext`, ключи и каркас
`Scaffold`. Только Flutter SDK — без сторонних пакетов и сетевых ресурсов.

## Запуск

```powershell
$env:PUB_CACHE = "D:\pub-cache"
cd D:\Task13
flutter pub get
flutter run -d edge
```

## Проверки

```powershell
flutter analyze
flutter test
flutter build web
```

## Структура

```
lib/
  main.dart              точка входа
  app.dart               MaterialApp и тема
  data/task_map.dart     50 заданий, 5 блоков, статусы
  screens/
    dashboard_screen.dart
    blocks_screen.dart   карта 50 заданий
    block1_screen.dart   StatelessWidget: 10 заданий
    block2_screen.dart   StatefulWidget: 10 заданий
    block3_screen.dart   BuildContext: 10 заданий
    block4_screen.dart   Keys: 10 заданий
    block5_screen.dart   Scaffold: 10 заданий
  widgets/lab_widgets.dart
test/
  task_map_test.dart
  widget_test.dart
  screens_test.dart
docs/
  TASKS_MAP.md
  00_REPORT.md
  ENVIRONMENT.md
```

## Что показано

| Экран | Содержание |
|---|---|
| 50 заданий | карта 5 блоков, прогресс и статусы |
| Тема 1 | визитка, рейтинг 4.5, бейдж статуса, прогресс, карта, тег, empty state |
| Тема 2 | лайк, секундомер, аккордеон, маска телефона, lifecycle observer, SMS-фокус |
| Тема 3 | MediaQuery, диалоги, SnackBar Undo, `Form.maybeOf`, аргументы маршрута, локальная тема |
| Тема 4 | `ReorderableListView`, `Dismissible`, `GlobalKey<FormState>`, `PageStorageKey`, `UniqueKey`, перенос виджета |
| Тема 5 | `SliverAppBar`, `bottomSheet`, два FAB, волна `ClipPath`, pinned footer, вложенный `Navigator`, экран банка |

Подробности: `docs/TASKS_MAP.md` и `docs/00_REPORT.md`.
