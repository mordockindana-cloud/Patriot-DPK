import 'package:flutter/material.dart';
import 'common.dart';

class ResetWidgetDemo extends StatefulWidget {
  const ResetWidgetDemo({super.key});

  @override
  State<ResetWidgetDemo> createState() => _ResetWidgetDemoState();
}

class _ResetWidgetDemoState extends State<ResetWidgetDemo> {
  Key _widgetKey = UniqueKey();

  void _restartComponent() {
    setState(() {
      _widgetKey = UniqueKey();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        HeavyInternalStateWidget(key: _widgetKey),
        ElevatedButton(
          onPressed: _restartComponent,
          child: const Text('Сбросить компонент с нуля'),
        ),
      ],
    );
  }
}

class HeavyInternalStateWidget extends StatefulWidget {
  const HeavyInternalStateWidget({super.key});

  @override
  State<HeavyInternalStateWidget> createState() => _HeavyInternalStateWidgetState();
}

class _HeavyInternalStateWidgetState extends State<HeavyInternalStateWidget> {
  late DateTime _initTime;

  @override
  void initState() {
    super.initState();
    _initTime = DateTime.now();
    print('Стейт инициализирован заново: $_initTime');
  }

  @override
  Widget build(BuildContext context) {
    return Text('Время старта стейта: $_initTime');
  }
}

class T21 extends StatefulWidget {
  final String label;
  const T21({super.key, this.label = 'Секунд'});
  @override
  State<T21> createState() => _T21S();
}

class _T21S extends State<T21> {
  Key k = UniqueKey();
  @override
  Widget build(BuildContext context) => Column(children: [
        Watch(key: k, label: widget.label),
        ElevatedButton(
            onPressed: () => setState(() => k = UniqueKey()),
            child: const Text('Сбросить')),
      ]);
}

class T22 extends StatefulWidget {
  const T22({super.key});
  @override
  State<T22> createState() => _T22S();
}

class _T22S extends State<T22> {
  Key k = UniqueKey();
  @override
  Widget build(BuildContext context) => Center(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 600),
            transitionBuilder: (c, a) => RotationTransition(turns: a, child: c),
            child: Icon(Icons.star, key: k, size: 80),
          ),
          ElevatedButton(
              onPressed: () => setState(() => k = UniqueKey()),
              child: const Text('Повернуть')),
        ]),
      );
}

class T23 extends StatefulWidget {
  const T23({super.key});
  @override
  State<T23> createState() => _T23S();
}

class _T23S extends State<T23> {
  Key k = UniqueKey();
  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.all(16),
        child: Column(children: [
          TextField(key: k, decoration: const InputDecoration(labelText: 'Текст')),
          ElevatedButton(
              onPressed: () => setState(() => k = UniqueKey()),
              child: const Text('Очистить')),
        ]),
      );
}

class T24 extends StatefulWidget {
  const T24({super.key});
  @override
  State<T24> createState() => _T24S();
}

class _T24S extends State<T24> {
  bool u = false;
  final r = ValueNotifier('');
  void run(bool v) {
    final sw = Stopwatch()..start();
    setState(() => u = v);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final m = v ? 'UniqueKey' : 'ValueKey';
      r.value = '$m: ${sw.elapsedMilliseconds} мс';
    });
  }

  @override
  Widget build(BuildContext context) => Column(children: [
        Row(children: [
          TextButton(onPressed: () => run(false), child: const Text('ValueKey')),
          TextButton(onPressed: () => run(true), child: const Text('UniqueKey')),
        ]),
        ValueListenableBuilder<String>(
            valueListenable: r, builder: (c, v, _) => Text(v)),
        Expanded(
          child: SingleChildScrollView(
            child: Column(children: [
              for (var i = 0; i < 500; i++)
                CheckTile('Элемент $i', key: u ? UniqueKey() : ValueKey(i))
            ]),
          ),
        ),
      ]);
}
