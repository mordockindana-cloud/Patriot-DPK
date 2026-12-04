# Asset Lab — практическая работа №12

Демонстрационное Flutter-приложение по работе с ресурсами: плотности экранов,
SVG и Lottie, кастомные шрифты, чтение JSON/CSV/бинарников через `rootBundle`,
FlutterGen и предзагрузка изображений.

## Запуск

```powershell
$env:PUB_CACHE = "D:\pub-cache"
cd D:\Task12
flutter pub get
dart run build_runner build
flutter run -d edge
```

## Проверки

```powershell
flutter analyze
flutter test
flutter build web
powershell -ExecutionPolicy Bypass -File ci\scripts\check_assets.ps1
```

## Структура

```
assets/
  images/             баннер, аватар (1.0x / 2.0x / 3.0x), галерея, тяжёлое фото
  icons/              SVG: логотип, карта, бейдж, кошелёк
  animations/         Lottie JSON: успех и загрузка
  fonts/              два семейства: BrandSans и BrandMono
  data/               cities.json, cities.csv, faq.json, countries.json, theme_config.json
  audio/              WAV-эффекты
  binary/             SQLite-база и бинарный файл
  archive/            ZIP со звуками
lib/
  gen/assets.gen.dart сгенерирован FlutterGen
  data/               репозиторий ресурсов и карта 50 заданий
  screens/            5 экранов тем + карта заданий
test/                 проверка JSON, плотностей, размера, Lottie и UI
ci/scripts/           проверка ассетов и генерация бинарных файлов
```

## Что показано в приложении

| Экран | Демонстрация |
|---|---|
| Блоки 1–5 | 50 заданий и их статусы |
| Тема 1 | выбор файла по DPR, `cacheWidth`, `cacheHeight`, `errorBuilder`, повтор паттерна, слайдер «до/после» |
| Тема 2 | `flutter_svg`, перекраска через `ColorFilter`, Lottie-контроллер, статусы доставки, спиннер в кнопке |
| Тема 3 | три начертания, табличные цифры, `textScaler`, fallback, градиент, селектор шрифтов |
| Тема 4 | `rootBundle` и `DefaultAssetBundle`, JSON/CSV, бинарники, копирование БД, ZIP |
| Тема 5 | сгенерированные пути, `precacheImage`, `precachePicture`, `imageCache`, адаптивный `cacheWidth` |

Подробности и ограничения: `docs/TASKS_MAP.md`, `docs/00_REPORT.md`.
