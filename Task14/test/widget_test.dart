import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:standard_widgets_lab/app.dart';

void main() {
  testWidgets('дашборд показывает темы и прокручивается до формы', (
    tester,
  ) async {
    await tester.pumpWidget(const StandardWidgetsLabApp());

    expect(find.text('Standard Widgets Lab · ПР №14'), findsOneWidget);
    expect(find.text('Стандартные виджеты'), findsOneWidget);
    expect(find.text('Тема 1 · Контейнеры'), findsOneWidget);
    expect(find.text('Тема 2 · Row, Column, Wrap'), findsOneWidget);

    await tester.scrollUntilVisible(find.text('Тема 5 · Формы'), 200);
    expect(find.text('Тема 5 · Формы'), findsOneWidget);
  });

  testWidgets('карта 50 заданий открывается', (tester) async {
    await tester.pumpWidget(const StandardWidgetsLabApp());

    await tester.tap(find.text('50 заданий · карта'));
    await tester.pumpAndSettle();

    expect(find.text('Заданий: 50'), findsOneWidget);
    expect(find.text('Блок 1. Контейнеры и геометрия'), findsOneWidget);
  });

  testWidgets('открывается экран темы 1', (tester) async {
    await tester.pumpWidget(const StandardWidgetsLabApp());

    await tester.tap(find.text('Тема 1 · Контейнеры'));
    await tester.pumpAndSettle();

    expect(find.text('Тема 1 · Контейнеры и геометрия'), findsOneWidget);
    expect(
      find.text('1. Карточка баланса с неоновым свечением'),
      findsOneWidget,
    );

    await tester.pumpWidget(const SizedBox());
    await tester.pump();
  });
}
