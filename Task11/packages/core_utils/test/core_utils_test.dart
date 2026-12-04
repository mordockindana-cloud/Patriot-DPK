import 'package:core_utils/core_utils.dart';
import 'package:test/test.dart';

void main() {
  test('formatBytes переводит в KB', () {
    expect(formatBytes(1536), '1.5 KB');
  });

  test('slugify убирает лишние символы', () {
    expect(slugify('Hello, Flutter World!'), 'hello-flutter-world');
  });

  test('VersionInfo разбирает строку', () {
    final info = VersionInfo.parse('2.4.1');
    expect(info.major, 2);
    expect(info.isStable, isTrue);
  });

  test('VersionInfo отвергает неполную версию', () {
    expect(() => VersionInfo.parse('2.4'), throwsFormatException);
  });
}
