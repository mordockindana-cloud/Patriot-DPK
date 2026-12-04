import 'package:assets_lab/app.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('дашборд показывает темы и блоки', (tester) async {
    await tester.pumpWidget(const AssetsLabApp());
    await tester.pumpAndSettle();

    expect(find.text('Блоки 1–5 · 50 заданий'), findsOneWidget);
    expect(find.text('Тема 1 · Плотности экранов'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Тема 5 · FlutterGen и precache'),
      200,
    );
    expect(find.text('Тема 5 · FlutterGen и precache'), findsOneWidget);
  });
}
