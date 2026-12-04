import 'package:assets_lab/data/task_map.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('карта содержит 50 заданий в 5 блоках', () {
    expect(taskBlocks.length, 5);
    expect(allTasks.length, 50);
    expect(allTasks.map((task) => task.number).toSet().length, 50);
  });

  test('статусы покрывают все задания', () {
    final sum = TaskStatus.values.map(countByStatus).reduce((a, b) => a + b);
    expect(sum, 50);
  });
}
