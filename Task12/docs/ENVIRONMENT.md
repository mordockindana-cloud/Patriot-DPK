# Окружение и ограничения

| Параметр | Значение |
|---|---|
| Flutter | 3.50.1 stable, `D:\flutter` |
| Dart | 3.14 (из Flutter SDK) |
| ОС | Windows 11 |
| Проект | `D:\Task12` |
| Pub-кэш | `D:\pub-cache` |
| Свободно на C: | ~2 ГБ (проект специально на D:) |
| Браузер | Microsoft Edge 158 |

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

## 2. FlutterGen и `flutter_svg`

При включённой интеграции:

```yaml
flutter_gen:
  integrations:
    flutter_svg: true
```

генератор создаёт для SVG не `String`, а `SvgGenImage`. Отсюда два способа:

```dart
SvgPicture.asset(Assets.icons.logo.path);
Assets.icons.logo.svg(width: 64);
```

Для `SvgAssetLoader` нужен именно `.path`.

## 3. `precachePicture` удалён

В `flutter_svg 2.5.1` метода `precachePicture` больше нет. Используется
`vg.loadPicture` из `vector_graphics` (реэкспортирован через `flutter_svg`):

```dart
final info = await vg.loadPicture(SvgAssetLoader(Assets.icons.logo.path), context);
info.picture.dispose();
```

## 4. `path_provider` на web

`getApplicationDocumentsDirectory()` на web бросает исключение. Копирование
SQLite-базы и распаковка ZIP обёрнуты в `try/catch`; при ошибке приложение
показывает список файлов архива, декодированный в памяти.

## 5. Шрифты

Используются системные `segoeui*.ttf` и `consola*.ttf`, скопированные в
`assets/fonts` под нейтральными именами. Для учебного проекта это заменяет
`google_fonts` и полностью убирает сетевую зависимость.

## 6. Lottie без интернета

Файлы `order_success.json` и `loading.json` написаны вручную: слои, shape,
ключевые кадры. Тест `test/assets_test.dart` проверяет, что библиотека их
разбирает.

## 7. Генерация ассетов

| Что | Команда |
|---|---|
| Растровые картинки | PowerShell + `System.Drawing` |
| WAV, SQLite, ZIP, BIN | `python ci\scripts\generate_binary_assets.py` |
| Класс `Assets` | `dart run build_runner build` |
| Проверка целостности | `powershell -File ci\scripts\check_assets.ps1` |

## 8. PowerShell и кириллица

Скрипт `check_assets.ps1` сохранён в UTF-8 с BOM: PowerShell 5.1 иначе
неверно читает русские строки.

## 9. Сборка

| Команда | Статус |
|---|---|
| `flutter build web` | ✅ |
| `flutter run -d edge` | ✅ |
| `flutter build apk` | не требуется для этой работы; Android SDK без лицензий |
| `flutter build windows` | требует Developer Mode (симлинки для плагинов) |
