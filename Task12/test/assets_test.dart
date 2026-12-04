import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:lottie/lottie.dart';

void main() {
  test('все JSON-файлы ассетов валидны', () {
    final files = Directory('assets/data')
        .listSync()
        .whereType<File>()
        .where((file) => file.path.endsWith('.json'));
    expect(files, isNotEmpty);
    for (final file in files) {
      expect(
        () => jsonDecode(file.readAsStringSync()),
        returnsNormally,
        reason: file.path,
      );
    }
  });

  test('у ключевых картинок есть версии 1.0x, 2.0x и 3.0x', () {
    for (final name in ['banner', 'avatar']) {
      for (final density in ['', '2.0x/', '3.0x/']) {
        final file = File('assets/images/$density$name.png');
        expect(file.existsSync(), isTrue, reason: file.path);
      }
    }
  });

  test('растровые ассеты не тяжелее 500 КБ', () {
    final files = Directory('assets/images')
        .listSync(recursive: true)
        .whereType<File>();
    for (final file in files) {
      expect(
        file.lengthSync(),
        lessThanOrEqualTo(500 * 1024),
        reason: file.path,
      );
    }
  });

  test('Lottie-анимация парсится библиотекой', () async {
    final bytes = File('assets/animations/order_success.json').readAsBytesSync();
    final composition = await LottieComposition.fromBytes(bytes);
    expect(composition.layers, isNotEmpty);
    expect(composition.duration.inMilliseconds, greaterThan(0));
  });

  test('CSV городов содержит шапку и строки', () {
    final lines = File('assets/data/cities.csv')
        .readAsLinesSync()
        .where((line) => line.trim().isNotEmpty)
        .toList();
    expect(lines.first, 'name;region;population');
    expect(lines.length, greaterThan(20));
  });
}
