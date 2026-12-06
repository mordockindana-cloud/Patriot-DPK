# Окружение и ограничения

| Параметр | Значение |
|---|---|
| Flutter | 3.50.1 stable, `D:\flutter` |
| Dart | 3.14 (из Flutter SDK) |
| ОС | Windows 11 |
| Проект | `D:\Task13` |
| Pub-кэш | `D:\pub-cache` |
| Целевая платформа | web (Edge) |
| UI-библиотека | `material_ui` |

## Обязательные переменные

```powershell
$env:PUB_CACHE = "D:\pub-cache"
```

## 1. Material вынесен из Flutter

Начиная с 3.47 `package:flutter/material.dart` помечен deprecated. Все экраны
импортируют:

```dart
import 'package:material_ui/material_ui.dart';
```

## 2. Нет сторонних зависимостей

Для работы с виджетами не нужны пакеты: используются только `flutter` и
`material_ui`. Это упрощает сборку и исключает сетевые запросы.

## 3. Целевая сборка

| Команда | Статус |
|---|---|
| `flutter analyze` | ✅ No issues found |
| `flutter test` | ✅ 8 тестов |
| `flutter build web` | ✅ Built build/web |
| `flutter build apk` | не требуется; Android SDK без лицензий |
| `flutter build windows` | требует Developer Mode для симлинков |

## 4. Таймеры и тесты

Виджеты с `Timer.periodic` отменяют таймер в `dispose()`. В виджет-тестах после
проверки экран заменяется на пустой `SizedBox`, чтобы освободить ресурсы.

## 5. PowerShell и кириллица

Если создаётся `.ps1` с русскими строками, файл сохраняется в UTF-8 с BOM:
PowerShell 5.1 иначе читает текст неверно.

## 6. Ограничение задания 39

Дублирование одного `GlobalKey` в двух местах дерева — это ошибка фреймворка,
которая роняет приложение. В лаборатории она показана кодом и пояснением, без
намеренного краша. Остальные задания имеют рабочие демонстрации.
