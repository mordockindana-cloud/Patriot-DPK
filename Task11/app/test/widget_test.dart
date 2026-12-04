import 'package:dependency_demo_app/app/app.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Dashboard показывает список тем', (tester) async {
    await tester.pumpWidget(const DependencyApp());

    expect(find.text('Dependency Lab'), findsOneWidget);
    expect(find.textContaining('Тема 1'), findsOneWidget);
    expect(find.textContaining('Тема 5'), findsOneWidget);
  });
}
