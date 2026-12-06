import 'package:flutter_test/flutter_test.dart';
import 'package:widgets_lab/data/task_map.dart';

void main() {
  test('карта содержит 50 заданий в 5 блоках', () {
    expect(taskBlocks.length, 5);
    expect(allTasks.length, 50);
    expect(allTasks.map((task) => task.number).toSet().length, 50);
    expect(allTasks.map((task) => task.number).toSet(), {
      for (var i = 1; i <= 50; i++) i,
    });
  });

  test('статусы покрывают все задания', () {
    final sum = TaskStatus.values.map(countByStatus).reduce((a, b) => a + b);
    expect(sum, 50);
  });
}
