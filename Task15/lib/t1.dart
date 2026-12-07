import 'package:flutter/material.dart';
import 'common.dart';

class TaskItem {
  final String id;
  final String title;
  TaskItem({required this.id, required this.title});
}

class TodoListScreen extends StatefulWidget {
  final int mode;
  const TodoListScreen({super.key, this.mode = 0});

  @override
  State<TodoListScreen> createState() => _TodoListScreenState();
}

class _TodoListScreenState extends State<TodoListScreen> {
  final List<TaskItem> _tasks = [
    TaskItem(id: 'task_1', title: 'Купить молоко'),
    TaskItem(id: 'task_2', title: 'Сдать лабораторную работу'),
    TaskItem(id: 'task_3', title: 'Запустить сборку проекта'),
  ];

  void _removeTask(int index) {
    setState(() {
      _tasks.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Список задач с ValueKey')),
      body: ListView.builder(
        itemCount: _tasks.length,
        itemBuilder: (context, index) {
          final task = _tasks[index];
          return TodoItemTile(
            key: widget.mode == 1
                ? null
                : widget.mode == 2
                    ? ObjectKey(task)
                    : ValueKey(task.id),
            task: task,
            onDelete: () => _removeTask(index),
          );
        },
      ),
    );
  }
}

class TodoItemTile extends StatefulWidget {
  final TaskItem task;
  final VoidCallback onDelete;

  const TodoItemTile({super.key, required this.task, required this.onDelete});

  @override
  State<TodoItemTile> createState() => _TodoItemTileState();
}

class _TodoItemTileState extends State<TodoItemTile> {
  bool _isChecked = false;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Checkbox(
        value: _isChecked,
        onChanged: (val) => setState(() => _isChecked = val ?? false),
      ),
      title: Text(widget.task.title),
      trailing: IconButton(
        icon: const Icon(Icons.delete, color: Colors.red),
        onPressed: widget.onDelete,
      ),
    );
  }
}

class T13 extends StatefulWidget {
  const T13({super.key});
  @override
  State<T13> createState() => _T13S();
}

class _T13S extends State<T13> {
  final l = [for (var i = 1; i <= 5; i++) 'Пункт $i'];
  @override
  Widget build(BuildContext context) => ReorderableListView(
        onReorder: (o, n) => setState(() {
          if (n > o) n--;
          l.insert(n, l.removeAt(o));
        }),
        children: [for (final s in l) CheckTile(s, key: ValueKey(s))],
      );
}

class T14 extends StatefulWidget {
  const T14({super.key});
  @override
  State<T14> createState() => _T14S();
}

class _T14S extends State<T14> {
  final l = [for (var i = 1; i <= 8; i++) 'Задача $i'];
  String q = '';
  @override
  Widget build(BuildContext context) => Column(children: [
        Padding(
          padding: const EdgeInsets.all(8),
          child: TextField(
              decoration: const InputDecoration(labelText: 'Поиск'),
              onChanged: (v) => setState(() => q = v)),
        ),
        Expanded(
          child: ListView(children: [
            for (final s in l.where((e) => e.toLowerCase().contains(q.toLowerCase())))
              CheckTile(s, key: ValueKey(s))
          ]),
        ),
      ]);
}

class T15 extends StatefulWidget {
  const T15({super.key});
  @override
  State<T15> createState() => _T15S();
}

class _T15S extends State<T15> {
  final k = GlobalKey<AnimatedListState>();
  final l = ['A', 'B', 'C', 'D'];
  void rm(int i) {
    final s = l.removeAt(i);
    k.currentState!.removeItem(
        i,
        (c, a) => SizeTransition(
            sizeFactor: a, child: CheckTile(s, key: ValueKey(s))));
  }

  @override
  Widget build(BuildContext context) => AnimatedList(
        key: k,
        initialItemCount: l.length,
        itemBuilder: (c, i, a) => SizeTransition(
            sizeFactor: a,
            child: CheckTile(l[i], key: ValueKey(l[i]), onDelete: () => rm(i))),
      );
}
