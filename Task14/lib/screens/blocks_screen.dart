import 'package:material_ui/material_ui.dart';

import '../data/task_map.dart';

class BlocksScreen extends StatelessWidget {
  const BlocksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final total = allTasks.length;
    final done = countByStatus(TaskStatus.done);

    return Scaffold(
      appBar: AppBar(title: const Text('50 заданий')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Заданий: $total',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  LinearProgressIndicator(value: done / total),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final status in TaskStatus.values)
                        Chip(
                          avatar: Icon(
                            _iconFor(status),
                            size: 16,
                            color: _colorFor(status),
                          ),
                          label: Text(
                            '${_labelFor(status)}: ${countByStatus(status)}',
                          ),
                          visualDensity: VisualDensity.compact,
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          for (final block in taskBlocks)
            Card(
              clipBehavior: Clip.antiAlias,
              child: ExpansionTile(
                title: Text(block.title),
                subtitle: Text('${block.tasks.length} заданий'),
                children: [
                  for (final task in block.tasks)
                    ListTile(
                      dense: true,
                      leading: CircleAvatar(
                        radius: 14,
                        child: Text('${task.number}'),
                      ),
                      title: Text(task.title),
                      subtitle: Text(
                        task.artifact,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 11),
                      ),
                      trailing: Icon(
                        _iconFor(task.status),
                        color: _colorFor(task.status),
                        size: 20,
                      ),
                    ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

String _labelFor(TaskStatus status) => switch (status) {
  TaskStatus.done => 'проверено',
  TaskStatus.artifact => 'частично',
  TaskStatus.doc => 'документ',
};

IconData _iconFor(TaskStatus status) => switch (status) {
  TaskStatus.done => Icons.check_circle,
  TaskStatus.artifact => Icons.inventory_2,
  TaskStatus.doc => Icons.description,
};

Color _colorFor(TaskStatus status) => switch (status) {
  TaskStatus.done => Colors.green,
  TaskStatus.artifact => Colors.teal,
  TaskStatus.doc => Colors.blue,
};
