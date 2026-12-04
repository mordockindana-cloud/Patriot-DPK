# Ассеты и ограничения

## Как объявлены ресурсы

```yaml
flutter:
  assets:
    - assets/images/
    - assets/icons/
    - assets/animations/
    - assets/data/
    - assets/audio/
    - assets/binary/
    - assets/archive/

  fonts:
    - family: BrandSans
      fonts:
        - asset: assets/fonts/BrandSans-Light.ttf
          weight: 300
        - asset: assets/fonts/BrandSans-Regular.ttf
          weight: 400
        - asset: assets/fonts/BrandSans-Bold.ttf
          weight: 700
```

Подпапки `2.0x` и `3.0x` отдельно объявлять не нужно: Flutter сам находит их
рядом с базовым файлом.

## Что сгенерировано скриптами

| Артефакт | Скрипт |
|---|---|
| `logo.png`, `banner` (1x/2x/3x), аватар, галерея, `heavy.jpg` | PowerShell + `System.Drawing` |
| `click.wav`, `beep.wav`, `success.wav` | `ci/scripts/generate_binary_assets.py` |
| `prepopulated.db` (SQLite) | тот же Python-скрипт |
| `sample.bin` (64 КБ) | тот же Python-скрипт |
| `sounds.zip` | тот же Python-скрипт |
| `lib/gen/assets.gen.dart` | `dart run build_runner build` |

Шрифты — системные Segoe UI и Consolas, скопированные в `assets/fonts/` под
именами `BrandSans-*` и `BrandMono-*`. Это демонстрация локальной упаковки:
приложение не делает сетевых запросов и не зависит от `google_fonts`.

## Задания, оставленные документом

### BlurHash (3)

Пакет `blurhash` декодирует компактную строку в размытое изображение. Схема:
показать `BlurHash`-заглушку, затем заменить её полноразмерным ассетом через
`AnimatedCrossFade`. В лаборатории не подключён, чтобы не добавлять ещё одну
зависимость.

### WebP (6)

```powershell
cwebp -q 85 assets/images/banner.png -o assets/images/banner.webp
```

Flutter читает WebP без плагинов. Экономия на фотографиях достигает 30–60 %.
Конвертер `cwebp` в окружении не установлен, поэтому PNG оставлены как есть.

### Параллакс (8)

```dart
SliverAppBar(
  expandedHeight: 240,
  flexibleSpace: FlexibleSpaceBar(
    background: Image.asset('assets/images/heavy.jpg', fit: BoxFit.cover),
  ),
)
```

### Интерактивная карта (11)

SVG сам по себе не даёт hit-test по отделам. Варианты: наложить прозрачные
`GestureDetector` по координатам или парсить SVG в `DrawableRoot` и проверять
точки. В демо карта только масштабируется.

### ValueDelegate (15)

```dart
Lottie.asset(
  'assets/animations/order_success.json',
  delegates: LottieDelegates(values: [
    ValueDelegate.color(['**'], path: ['Fill 1'], value: [Colors.red]),
  ]),
)
```

### Таббар (13), PageView (17), FPS (20)

Анимации в таббаре и `PageView` требуют отдельных Lottie-файлов под каждую
иконку. FPS замеряется через DevTools Performance overlay: включить
`showPerformanceOverlay: true` и листать список из 100 SVG.

### Шрифт иконок (24)

Иконки собираются на fluttericon.com: 5 SVG → `.ttf` + `IconData`.
В проекте используется `flutter_svg`, поэтому отдельный IconFont не нужен.

### Локали (28)

```dart
TextStyle(
  fontFamily: 'BrandSans',
  fontFamilyFallback: ['NotoCyrillic', 'NotoArabic', 'NotoCJK'],
)
```

### ПДД, Markdown, PEM (35–37)

- ПДД: JSON с вопросами + `Image.asset` для картинок.
- Markdown: пакет `flutter_markdown`, файл `assets/docs/changelog.md`.
- PEM: `rootBundle.loadString('assets/certs/public.pem')`, затем `SecurityContext`.

### Память и слабые устройства (42, 48)

- DevTools → Memory → diff снимков до и после открытия галереи.
- RAM: пакет `device_info_plus`, проверка `totalMemory < 3 ГБ`, отключение
  `Lottie` и тяжёлых `precacheImage`.

### `shared_ui` (45)

Пакет с `assets/` и `pubspec.yaml` подключается так:

```yaml
dependencies:
  shared_ui:
    path: ../packages/shared_ui
```

В коде путь получает префикс пакета: `assets/images/logo.png` →
`packages/shared_ui/assets/images/logo.png`.

### `CustomPainter` (49)

SVG компилируется в `ui.Picture` один раз и рисуется через `canvas.drawPicture`.
Это быстрее повторного парсинга XML, но требует отдельного пайплайна сборки.
