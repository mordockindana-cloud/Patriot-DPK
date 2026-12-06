import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgets_lab/screens/block1_screen.dart';
import 'package:widgets_lab/screens/block2_screen.dart';
import 'package:widgets_lab/screens/block3_screen.dart';
import 'package:widgets_lab/screens/block4_screen.dart';
import 'package:widgets_lab/screens/block5_screen.dart';

void main() {
  final screens = <String, Widget>{
    'Тема 1 · StatelessWidget': const Block1Screen(),
    'Тема 2 · StatefulWidget': const Block2Screen(),
    'Тема 3 · BuildContext': const Block3Screen(),
    'Тема 4 · Keys': const Block4Screen(),
    'Тема 5 · Scaffold': const Block5Screen(),
  };

  for (final entry in screens.entries) {
    testWidgets('экран «${entry.key}» собирается', (tester) async {
      await tester.pumpWidget(MaterialApp(home: entry.value));
      await tester.pump(const Duration(milliseconds: 400));
      expect(find.text(entry.key), findsOneWidget);
      await tester.pumpWidget(const SizedBox());
      await tester.pump();
    });
  }
}
