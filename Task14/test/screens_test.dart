import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:standard_widgets_lab/screens/block1_screen.dart';
import 'package:standard_widgets_lab/screens/block2_screen.dart';
import 'package:standard_widgets_lab/screens/block3_screen.dart';
import 'package:standard_widgets_lab/screens/block4_screen.dart';
import 'package:standard_widgets_lab/screens/block5_screen.dart';
import 'package:standard_widgets_lab/screens/practice_screen.dart';

void main() {
  final screens = <String, Widget>{
    'Тема 1 · Контейнеры и геометрия': const Block1Screen(),
    'Тема 2 · Row, Column, Stack, Wrap': const Block2Screen(),
    'Тема 3 · Списки и сетки': const Block3Screen(),
    'Тема 4 · Интерактивность и жесты': const Block4Screen(),
    'Тема 5 · Формы и валидация': const Block5Screen(),
    'Закрепление тем · 25 заданий': const PracticeScreen(),
  };

  for (final entry in screens.entries) {
    testWidgets('экран «${entry.key}» собирается', (tester) async {
      await tester.pumpWidget(MaterialApp(home: entry.value));
      await tester.pump(const Duration(milliseconds: 400));
      expect(
        find.descendant(
          of: find.byType(AppBar),
          matching: find.text(entry.key),
        ),
        findsOneWidget,
      );
      await tester.pumpWidget(const SizedBox());
      await tester.pump();
    });
  }
}
