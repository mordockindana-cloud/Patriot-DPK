import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../lib/counter_page.dart';

void main() {
  testWidgets('проверяет текст и нажатие кнопки', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: CounterPage()));
    expect(find.text('0'), findsOneWidget);
    await tester.tap(find.text('Добавить'));
    await tester.pump();
    expect(find.text('1'), findsOneWidget);
  });
}
