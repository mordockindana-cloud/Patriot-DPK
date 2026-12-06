import 'package:flutter_test/flutter_test.dart';
import 'package:standard_widgets_lab/data/task_map.dart';

void main() {
  test('50 уникальных заданий в 5 блоках', () {
    expect(taskBlocks.length, 5);
    expect(allTasks.length, 50);
    for (final block in taskBlocks) {
      expect(block.tasks.length, 10);
    }
    final numbers = allTasks.map((task) => task.number).toSet();
    expect(numbers.length, 50);
    expect(numbers.reduce((a, b) => a < b ? a : b), 1);
    expect(numbers.reduce((a, b) => a > b ? a : b), 50);
  });

  test('статусы покрывают все задания', () {
    final total = TaskStatus.values
        .map(countByStatus)
        .fold<int>(0, (sum, value) => sum + value);
    expect(total, allTasks.length);
    expect(countByStatus(TaskStatus.done), 50);
    expect(countByStatus(TaskStatus.artifact), 0);
    expect(countByStatus(TaskStatus.doc), 0);
  });
}
