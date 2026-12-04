# Отчёт по практической работе №12

**Студент:** ______________________
**Группа:** ______________________
**Дата:** ______________________

## 1. Цель и окружение

Освоить `AssetBundle`: плотности экранов, SVG и Lottie, кастомные шрифты,
чтение JSON/бинарников через `rootBundle`, FlutterGen и предзагрузку.

| Параметр | Значение |
|---|---|
| Flutter | 3.50.1 stable, Dart 3.14 |
| ОС | Windows 11 |
| Проект | `D:\Task12` (на `C:` нет места) |
| Кэш Pub | `D:\pub-cache` |
| UI-библиотека | `material_ui` (Material вынесен из Flutter 3.50) |

## 2. Тема 1. Растровая графика и плотности

Сделано:

- три версии баннера и аватара: `1.0x` (200×100 / 96×96), `2.0x`, `3.0x`;
- на экране видно, какой физический файл выбрал Flutter: `AssetImage.obtainKey`
  возвращает имя вида `assets/images/3.0x/banner.png` для DPR 3.0;
- `cacheWidth` меняется ползунком, рядом считается размер декодированного буфера;
- `cacheHeight: 150` для галереи из шести изображений;
- `errorBuilder` на заведомо отсутствующем пути;
- `CircleAvatar` с `AssetImage`, повторяющийся паттерн `ImageRepeat.repeat`;
- интерактивное сравнение «До/После» на `ClipRect` + `Align` + `Slider`.

Ключевой вывод: путь в коде один, а файлов три; выбор делает движок по
`devicePixelRatio`. Если декодировать 1600×1000 без ограничения, буфер занимает
около 6,1 МБ (`1600 × 1000 × 4 байта`), поэтому `cacheWidth` обязателен для
списков и иконок.

## 3. Тема 2. SVG и Lottie

- `flutter_svg 2.5.1`: логотип, карта торгового зала, бейджи;
- перекраска SVG через `ColorFilter.mode(..., BlendMode.srcIn)`;
- `lottie 3.8.2`: две анимации — загрузка и успешный заказ;
- `AnimationController` связан со `Slider`: прогресс можно двигать вручную;
- кнопка «Оформить заказ» на 1,5 с заменяет текст на Lottie-спиннер, затем
  показывает полноэкранную анимацию успеха;
- статусы доставки переключают анимацию через `SegmentedButton`;
- заблокированные бейджи обесцвечены `ColorFilter.mode(grey, saturation)` и
  полупрозрачны.

JSON-анимации написаны вручную по спецификации Lottie (слои, shape, keyframes).
Валидность проверяется тестом: `LottieComposition.fromBytes` парсит файл и
возвращает непустой список слоёв.

## 4. Тема 3. Типографика

- два семейства: `BrandSans` (Light / Regular / Italic / Bold) и `BrandMono`;
- шрифты лежат в `assets/fonts`, сетевых запросов нет;
- таймер `чч:мм:сс` использует `FontFeature.tabularFigures()` — цифры не дёргаются;
- масштабирование через `MediaQuery.textScalerOf(context)`;
- `fontFamilyFallback` для греческого, китайского и арабского;
- `ShaderMask` с градиентом, `letterSpacing: 4.0`, буквица;
- селектор гарнитуры (Sans / Mono / Serif) переключает `TextStyle` на лету.

## 5. Тема 4. Текстовые и бинарные ресурсы

| Ресурс | Размер | Что делает приложение |
|---|---|---|
| `privacy.txt` | ~2 КБ | прокручиваемый текст политики |
| `cities.json` | 24 города | поиск по первым буквам |
| `cities.csv` | 24 строки | альтернативный парсер `;` |
| `countries.json` | 18 стран | чипы с флагами и кодами |
| `faq.json` | 5 вопросов | `ExpansionTile` |
| `theme_config.json` | палитра | цветовые свотчи |
| `sample.bin` | 64 КБ | `rootBundle.load` → размер |
| `click.wav` | 10,8 КБ | размер аудио |
| `prepopulated.db` | 8 КБ | копирование в каталог документов |
| `sounds.zip` | 31,7 КБ | распаковка через `archive` |

`DefaultAssetBundle.of(context)` используется для чтения FAQ: в виджет-тестах
бандл можно подменить, не меняя код экрана. Эмулятор задержки API добавляет
`Future.delayed(500 мс)` и показывает фактическое время ответа.

На web `path_provider` недоступен, поэтому копирование БД и распаковка
показывают сообщение об ошибке, а список файлов архива всё равно выводится.

## 6. Тема 5. FlutterGen и предзагрузка

`flutter_gen_runner 5.15.1` сгенерировал `lib/gen/assets.gen.dart`:

```dart
Assets.images.banner.path
Assets.images.banner.image(width: 200, cacheWidth: 400)
Assets.data.faq
Assets.icons.logo.path
```

Настройки в `pubspec.yaml`:

```yaml
flutter_gen:
  output: lib/gen/
  line_length: 80
  integrations:
    flutter_svg: true
```

Предзагрузка:

- `precacheImage` для фото 1600×1000 с замером времени;
- `vg.loadPicture(SvgAssetLoader(...))` для SVG;
- пакетный прогрев шести изображений с прогресс-баром;
- статистика `imageCache` (байты, живые картинки, очередь) и очистка;
- адаптивный `cacheWidth = ширина × DPR / 2`.

## 7. Проверки

| Команда | Результат |
|---|---|
| `flutter analyze` | No issues found |
| `flutter test` | 8 тестов |
| `flutter build web` | Built `build/web` |
| `check_assets.ps1` | OK: дубликатов нет, плотности на месте |
| `dart run build_runner build` | `assets.gen.dart` |
| `LottieComposition.fromBytes` | 2 слоя, длительность > 0 |

Тесты проверяют:

1. все JSON-файлы разбираются;
2. у баннера и аватара есть `1.0x`, `2.0x`, `3.0x`;
3. ни одна картинка не тяжелее 500 КБ;
4. Lottie-файл валиден;
5. CSV содержит шапку и больше 20 строк;
6. карта заданий — 50 уникальных пунктов в 5 блоках;
7. дашборд показывает темы;
8. сумма статусов равна 50.

## 8. Журнал проблем

| Проблема | Причина | Решение |
|---|---|---|
| `package:flutter/material.dart` deprecated | Flutter 3.50 вынес Material | импорт `material_ui` |
| FlutterGen переименовал `cities` | интеграция `flutter_svg` | `citiesJson` / `citiesCsv` |
| `SvgPicture.asset(Assets.icons.logo)` | после интеграции это `SvgGenImage` | `.path` или `.svg()` |
| `precachePicture` отсутствует | удалён в flutter_svg 2.5 | `vg.loadPicture` |
| `path_provider` на web | плагин не поддерживает web | try/catch + fallback на список ZIP |
| нет Lottie-ассетов | офлайн-окружение | JSON написан вручную и проверен тестом |
| нет Google Fonts | нет сети/лишняя зависимость | локальные Segoe UI / Consolas |

## 9. Вывод

Подсистема ресурсов проверена целиком: один путь к картинке обслуживает три
плотности, SVG и Lottie дают масштабируемую графику без потери качества,
локальные шрифты работают офлайн, `rootBundle` читает текст, JSON, CSV, SQLite
и ZIP, а FlutterGen превращает строковые пути в проверяемые компилятором
константы. Предзагрузка и ограничение `cacheWidth` управляют памятью: без них
тяжёлое фото занимает около 6 МБ, с `cacheWidth: 400` — примерно 0,4 МБ.
