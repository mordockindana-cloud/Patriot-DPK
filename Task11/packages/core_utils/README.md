# core_utils

Чистый Dart-пакет без зависимости от Flutter.

## Возможности

- `formatBytes(int)` — человекочитаемый размер.
- `slugify(String)` — приведение строки к slug.
- `VersionInfo` — разбор `MAJOR.MINOR.PATCH`.

## Пример

```dart
import 'package:core_utils/core_utils.dart';

void main() {
  print(formatBytes(1536));
  print(VersionInfo.parse('2.4.1').isStable);
}
```
