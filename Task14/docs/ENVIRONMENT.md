# Окружение и ограничения

| Параметр | Значение |
|---|---|
| Flutter | 3.50.1 stable |
| Dart | 3.14 |
| ОС | Windows 11 |
| Проект | `D:\Task14` |
| Pub-кэш | `D:\pub-cache` |
| UI-библиотека | `material_ui ^1.12.0` |
| Целевая платформа | web (Edge) |

## Команды

```powershell
$env:PUB_CACHE = "D:\pub-cache"
cd D:\Task14
flutter pub get
flutter analyze
flutter test
flutter build web
```

## Статус проверок

| Команда | Статус |
|---|---|
| `flutter analyze` | проверяется |
| `flutter test` | проверяется |
| `flutter build web` | проверяется |

## Ограничения

- Проект создан только с платформой web: Android SDK и Windows Desktop
  в этом окружении недоступны.
- Все виджеты — из Flutter SDK. Пунктирная рамка сделана через
  `CustomPainter`, размытие стекла — через `BackdropFilter` и `ImageFilter`,
  поэтому дополнительные пакеты не нужны.
- `HapticFeedback` на web может игнорироваться браузером; вызов безопасен
  и не приводит к ошибке.
- Некоторые демо используют вложенные прокручиваемые области с фиксированной
  высотой, чтобы внешний `ListView` экрана оставался предсказуемым.
