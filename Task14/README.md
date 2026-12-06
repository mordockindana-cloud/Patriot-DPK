# Standard Widgets Lab — практическая работа №14

Учебное приложение по стандартным виджетам Flutter: контейнеры и геометрия,
`Row`/`Column`/`Stack`/`Wrap`, списки и сетки, кнопки и жесты, формы и
валидация. Только Flutter SDK — без сторонних пакетов и ассетов.

## Что внутри

- 5 экранов тем: по 10 смешанных заданий на каждую (всего 50).
- Экран «25 закреплений»: по 5 небольших упражнений из теории каждой темы.
- Карта заданий со статусами и прогрессом.
- Дашборд с быстрым переходом к любой теме.

## Запуск

```powershell
$env:PUB_CACHE = "D:\pub-cache"
cd D:\Task14
flutter pub get
flutter run -d edge
```

## Проверка

```powershell
flutter analyze
flutter test
flutter build web
```

## Структура

```
lib/
  main.dart
  app.dart
  data/task_map.dart          50 заданий, 5 блоков, статусы
  widgets/lab_widgets.dart    SectionCard, InfoRow, DemoCaption
  screens/
    dashboard_screen.dart     навигация по темам
    blocks_screen.dart        карта 50 заданий
    practice_screen.dart      25 упражнений по темам
    block1_screen.dart        Тема 1: контейнеры и геометрия (1–10)
    block2_screen.dart        Тема 2: Row, Column, Stack, Wrap (11–20)
    block3_screen.dart        Тема 3: списки и сетки (21–30)
    block4_screen.dart        Тема 4: интерактивность и жесты (31–40)
    block5_screen.dart        Тема 5: формы и валидация (41–50)
test/
  task_map_test.dart
  widget_test.dart
  screens_test.dart
docs/
  00_REPORT.md
  ENVIRONMENT.md
  TASKS_MAP.md
```

## Охват

| Часть задания | Статус |
|---|---|
| 5 тем теории | ✅ экраны тем + «25 закреплений» |
| 25 заданий для закрепления | ✅ `practice_screen.dart` |
| 50 смешанных заданий | ✅ 5 блоков по 10 |

Подробная карта — `docs/TASKS_MAP.md`, отчёт — `docs/00_REPORT.md`.

## Окружение

Flutter 3.50.1 stable, Dart 3.14, Windows 11, целевая сборка — web (Edge).
UI-импорт — `package:material_ui/material_ui.dart`.
