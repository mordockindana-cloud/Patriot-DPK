import 'package:flutter/material.dart';
import 'common.dart';

class K41 extends StatefulWidget {
  const K41({super.key});
  @override
  State<K41> createState() => _K41S();
}

class _K41S extends State<K41> {
  int i = 0;
  final n = ['Главная', 'Поиск', 'Уведомления', 'Профиль'];
  @override
  Widget build(BuildContext context) => Scaffold(
        body: ListView.builder(
          key: PageStorageKey('p$i'),
          itemCount: 100,
          itemBuilder: (c, j) => ListTile(title: Text('${n[i]} $j')),
        ),
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: i,
          type: BottomNavigationBarType.fixed,
          onTap: (v) => setState(() => i = v),
          items: [
            for (final s in n)
              BottomNavigationBarItem(icon: const Icon(Icons.circle), label: s)
          ],
        ),
      );
}

class K43 extends StatefulWidget {
  const K43({super.key});
  @override
  State<K43> createState() => _K43S();
}

class _K43S extends State<K43> {
  PageStorageBucket b = PageStorageBucket();
  Key rk = UniqueKey();
  bool show = true;
  @override
  Widget build(BuildContext context) => Column(children: [
        Row(children: [
          Switch(value: show, onChanged: (v) => setState(() => show = v)),
          ElevatedButton(
              onPressed: () => setState(() {
                    b = PageStorageBucket();
                    rk = UniqueKey();
                  }),
              child: const Text('Выйти')),
        ]),
        Expanded(
          child: PageStorage(
            bucket: b,
            child: show
                ? KeyedSubtree(
                    key: rk,
                    child: ListView.builder(
                      key: const PageStorageKey('feed'),
                      itemCount: 100,
                      itemBuilder: (c, i) => ListTile(title: Text('Лента $i')),
                    ),
                  )
                : const Center(child: Text('Скрыто')),
          ),
        ),
      ]);
}

class K44 extends StatefulWidget {
  const K44({super.key});
  @override
  State<K44> createState() => _K44S();
}

class _K44S extends State<K44> {
  bool show = true;
  @override
  Widget build(BuildContext context) => Column(children: [
        Switch(value: show, onChanged: (v) => setState(() => show = v)),
        Expanded(
          child: show
              ? ListView(children: [
                  for (var i = 0; i < 6; i++)
                    ExpansionTile(
                      key: PageStorageKey('e$i'),
                      title: Text('Категория $i'),
                      children: const [ListTile(title: Text('Товар'))],
                    )
                ])
              : const Center(child: Text('Скрыто')),
        ),
      ]);
}

class K45 extends StatefulWidget {
  const K45({super.key});
  @override
  State<K45> createState() => _K45S();
}

class _K45S extends State<K45> {
  RangeValues r = const RangeValues(100, 500);
  @override
  Widget build(BuildContext context) => Center(
        child: ElevatedButton(
          onPressed: () => showDialog(
            context: context,
            builder: (_) => StatefulBuilder(
              builder: (c, s) => AlertDialog(
                title: Text('Цена: ${r.start.round()} - ${r.end.round()}'),
                content: RangeSlider(
                    values: r, min: 0, max: 1000, onChanged: (v) => s(() => r = v)),
              ),
            ),
          ),
          child: const Text('Фильтр цен'),
        ),
      );
}

class K46 extends StatefulWidget {
  const K46({super.key});
  @override
  State<K46> createState() => _K46S();
}

class _K46S extends State<K46> {
  bool g = false;
  final gk = List.generate(1000, (_) => GlobalKey());
  final r = ValueNotifier('');
  void run(bool v) {
    final sw = Stopwatch()..start();
    setState(() => g = v);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final m = v ? 'GlobalKey' : 'ValueKey';
      r.value = '$m: ${sw.elapsedMilliseconds} мс';
    });
  }

  @override
  Widget build(BuildContext context) => Column(children: [
        Row(children: [
          TextButton(onPressed: () => run(true), child: const Text('GlobalKey')),
          TextButton(onPressed: () => run(false), child: const Text('ValueKey')),
        ]),
        ValueListenableBuilder<String>(valueListenable: r, builder: (c, v, _) => Text(v)),
        Expanded(
          child: SingleChildScrollView(
            child: Column(children: [
              for (var i = 0; i < 1000; i++)
                CheckTile('Элемент $i', key: g ? gk[i] : ValueKey(i))
            ]),
          ),
        ),
      ]);
}

class WebStub extends StatefulWidget {
  final String url;
  const WebStub(this.url);
  @override
  State<WebStub> createState() => _WebStubS();
}

class _WebStubS extends State<WebStub> {
  final t = DateTime.now();
  @override
  Widget build(BuildContext context) =>
      Center(child: Text('${widget.url}\nзагружено: $t', textAlign: TextAlign.center));
}

class K47 extends StatefulWidget {
  const K47({super.key});
  @override
  State<K47> createState() => _K47S();
}

class _K47S extends State<K47> {
  int i = 0;
  @override
  Widget build(BuildContext context) => Column(children: [
        Row(children: [
          TextButton(onPressed: () => setState(() => i = 0), child: const Text('Вкладка 1')),
          TextButton(onPressed: () => setState(() => i = 1), child: const Text('Вкладка 2')),
        ]),
        Expanded(
          child: KeyedSubtree(
              key: ValueKey(i),
              child: WebStub(['https://example.com/a', 'https://example.com/b'][i])),
        ),
      ]);
}

class KeyFactory {
  static ValueKey<String> of(String type, Object id) => ValueKey('$type:$id');
  static ValueKey<String> pair(String type, Object a, Object b) =>
      ValueKey('$type:$a:$b');
}

class Card50 extends StatefulWidget {
  final int id;
  final VoidCallback onDelete, onExpand;
  const Card50({super.key, required this.id, required this.onDelete, required this.onExpand});
  @override
  State<Card50> createState() => _Card50S();
}

class _Card50S extends State<Card50> {
  int p = 0;
  @override
  Widget build(BuildContext context) => Card(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          ListTile(
            title: Text('Аналитика ${widget.id}'),
            trailing: Row(mainAxisSize: MainAxisSize.min, children: [
              IconButton(icon: const Icon(Icons.fullscreen), onPressed: widget.onExpand),
              IconButton(icon: const Icon(Icons.delete), onPressed: widget.onDelete),
            ]),
          ),
          SegmentedButton<int>(
            segments: const [
              ButtonSegment(value: 0, label: Text('День')),
              ButtonSegment(value: 1, label: Text('Неделя')),
              ButtonSegment(value: 2, label: Text('Месяц')),
            ],
            selected: {p},
            onSelectionChanged: (s) => setState(() => p = s.first),
          ),
          SizedBox(
            height: 70,
            child: Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
              for (var i = 0; i < 7; i++)
                Expanded(
                  child: Container(
                      height: 10.0 + (i * 7 + p * 13 + widget.id * 5) % 50,
                      margin: const EdgeInsets.all(2),
                      color: Colors.blue),
                )
            ]),
          ),
        ]),
      );
}

class K50 extends StatefulWidget {
  const K50({super.key});
  @override
  State<K50> createState() => _K50S();
}

class _K50S extends State<K50> {
  final ids = [
    [for (var i = 1; i <= 8; i++) i],
    [for (var i = 101; i <= 108; i++) i],
  ];
  final gk = <int, GlobalKey>{};
  int cur = 0, n = 200;
  int? e;

  Widget card(int id) => Card50(
        key: gk.putIfAbsent(id, () => GlobalKey()),
        id: id,
        onDelete: () => setState(() {
          ids[cur].remove(id);
          if (e == id) e = null;
        }),
        onExpand: () => setState(() => e = e == id ? null : id),
      );

  @override
  Widget build(BuildContext context) => Stack(children: [
        Column(children: [
          Row(children: [
            for (var d = 0; d < 2; d++)
              TextButton(onPressed: () => setState(() => cur = d), child: Text('Дашборд ${d + 1}')),
            IconButton(icon: const Icon(Icons.add), onPressed: () => setState(() => ids[cur].add(n++))),
          ]),
          Expanded(
            child: ReorderableListView(
              key: PageStorageKey('d$cur'),
              onReorder: (o, m) => setState(() {
                if (m > o) m--;
                ids[cur].insert(m, ids[cur].removeAt(o));
              }),
              children: [
                for (final id in ids[cur])
                  id == e
                      ? SizedBox(key: ValueKey(id), height: 60)
                      : KeyedSubtree(key: ValueKey(id), child: card(id)),
              ],
            ),
          ),
        ]),
        if (e != null)
          Positioned.fill(child: Material(child: SingleChildScrollView(child: card(e!)))),
      ]);
}
