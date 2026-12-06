import 'package:flutter_test/flutter_test.dart';
import 'package:widgets_lab/app.dart';

void main() {
  testWidgets('дашборд показывает темы и карту заданий', (tester) async {
    await tester.pumpWidget(const WidgetsLabApp());
    await tester.pumpAndSettle();

    expect(find.text('50 заданий · карта'), findsOneWidget);
    expect(find.text('Тема 1 · StatelessWidget'), findsOneWidget);

    await tester.scrollUntilVisible(find.text('Тема 5 · Scaffold'), 200);
    expect(find.text('Тема 5 · Scaffold'), findsOneWidget);
  });
}
