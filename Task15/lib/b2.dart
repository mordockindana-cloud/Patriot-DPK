import 'dart:async';
import 'package:flutter/material.dart';
import 'common.dart';

class K11 extends StatefulWidget {
  const K11({super.key});
  @override
  State<K11> createState() => _K11S();
}

class _K11S extends State<K11> {
  final l = [for (var i = 1; i <= 6; i++) 'Трек $i'];
  @override
  Widget build(BuildContext context) => ReorderableListView(
        onReorder: (o, n) => setState(() {
          if (n > o) n--;
          l.insert(n, l.removeAt(o));
        }),
        children: [
          for (final s in l)
            ListTile(key: ValueKey(s), leading: const Icon(Icons.music_note), title: Text(s))
        ],
      );
}

class K12 extends StatefulWidget {
  const K12({super.key});
  @override
  State<K12> createState() => _K12S();
}

class _K12S extends State<K12> {
  final c = [
    [1, 2, 3],
    [4]
  ];
  @override
  Widget build(BuildContext context) => Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        for (var i = 0; i < 2; i++)
          Expanded(
            child: DragTarget<int>(
              onAcceptWithDetails: (d) => setState(() {
                for (final l in c) {
                  l.remove(d.data);
                }
                c[i].add(d.data);
              }),
              builder: (x, a, r) => Container(
                height: 400,
                margin: const EdgeInsets.all(8),
                color: Colors.black12,
                child: Column(children: [
                  Text(i == 0 ? 'В работе' : 'Готово'),
                  for (final id in c[i])
                    Draggable<int>(
                      key: ValueKey(id),
                      data: id,
                      feedback: Material(
                          child: Container(
                              width: 150,
                              padding: const EdgeInsets.all(16),
                              child: Text('Задача $id'))),
                      child: Card(child: ListTile(title: Text('Задача $id'))),
                    )
                ]),
              ),
            ),
          )
      ]);
}

class K13 extends StatefulWidget {
  const K13({super.key});
  @override
  State<K13> createState() => _K13S();
}

class _K13S extends State<K13> {
  final l = [for (var i = 1; i <= 8; i++) 'Письмо $i'];
  @override
  Widget build(BuildContext context) => ListView(children: [
        for (final s in l)
          Dismissible(
              key: ValueKey(s),
              onDismissed: (_) => setState(() => l.remove(s)),
              child: ListTile(title: Text(s)))
      ]);
}

class K14 extends StatefulWidget {
  const K14({super.key});
  @override
  State<K14> createState() => _K14S();
}

class _K14S extends State<K14> {
  final l = [for (var i = 1; i <= 10; i++) i];
  final sel = <int>{};
  @override
  Widget build(BuildContext context) => Column(children: [
        ElevatedButton(
            onPressed: () => setState(() {
                  l.removeWhere(sel.contains);
                  sel.clear();
                }),
            child: const Text('Удалить выбранные')),
        Expanded(
          child: ListView(children: [
            for (final i in l)
              CheckboxListTile(
                key: ValueKey(i),
                title: Text('Позиция $i'),
                value: sel.contains(i),
                onChanged: (v) => setState(() => v! ? sel.add(i) : sel.remove(i)),
              )
          ]),
        ),
      ]);
}

class K15 extends StatefulWidget {
  const K15({super.key});
  @override
  State<K15> createState() => _K15S();
}

class _K15S extends State<K15> {
  final l = [for (var i = 1; i <= 9; i++) i];
  @override
  Widget build(BuildContext context) => GridView.count(crossAxisCount: 3, children: [
        for (final id in l)
          DragTarget<int>(
            key: ValueKey(id),
            onAcceptWithDetails: (d) => setState(() {
              final a = l.indexOf(d.data), b = l.indexOf(id);
              l[a] = id;
              l[b] = d.data;
            }),
            builder: (c, x, y) => Draggable<int>(
              data: id,
              feedback: Material(
                  child: Container(
                      width: 80,
                      height: 80,
                      color: Colors.orange,
                      child: Center(child: Text('$id')))),
              child: Container(
                  margin: const EdgeInsets.all(4),
                  color: Colors.primaries[id * 2],
                  child: Center(child: Text('$id'))),
            ),
          )
      ]);
}

class Fav extends StatefulWidget {
  const Fav({super.key});
  @override
  State<Fav> createState() => _FavS();
}

class _FavS extends State<Fav> {
  bool f = false;
  @override
  Widget build(BuildContext context) => IconButton(
      icon: Icon(f ? Icons.favorite : Icons.favorite_border),
      onPressed: () => setState(() => f = !f));
}

class K16 extends StatefulWidget {
  const K16({super.key});
  @override
  State<K16> createState() => _K16S();
}

class _K16S extends State<K16> {
  final p = [
    {'n': 'Телефон', 'p': 500, 'r': 4.5, 'd': 3},
    {'n': 'Ноутбук', 'p': 900, 'r': 4.8, 'd': 1},
    {'n': 'Наушники', 'p': 100, 'r': 4.1, 'd': 2},
    {'n': 'Часы', 'p': 200, 'r': 4.9, 'd': 4},
  ];
  void s(String k) =>
      setState(() => p.sort((a, b) => (a[k] as num).compareTo(b[k] as num)));
  @override
  Widget build(BuildContext context) => Column(children: [
        Row(children: [
          TextButton(onPressed: () => s('p'), child: const Text('Цена')),
          TextButton(onPressed: () => s('r'), child: const Text('Рейтинг')),
          TextButton(onPressed: () => s('d'), child: const Text('Новизна')),
        ]),
        Expanded(
          child: ListView(children: [
            for (final m in p)
              ListTile(
                key: ValueKey(m['n']),
                title: Text('${m['n']}'),
                subtitle: Text('Цена ${m['p']}, рейтинг ${m['r']}'),
                trailing: const Fav(),
              )
          ]),
        ),
      ]);
}

class K17 extends StatefulWidget {
  const K17({super.key});
  @override
  State<K17> createState() => _K17S();
}

class _K17S extends State<K17> {
  final k = GlobalKey<AnimatedListState>();
  final l = ['Элемент 3', 'Элемент 2', 'Элемент 1'];
  int n = 3;
  @override
  Widget build(BuildContext context) => Column(children: [
        ElevatedButton(
            onPressed: () {
              l.insert(0, 'Элемент ${++n}');
              k.currentState!.insertItem(0);
            },
            child: const Text('Добавить в начало')),
        Expanded(
          child: AnimatedList(
            key: k,
            initialItemCount: l.length,
            itemBuilder: (c, i, a) => SizeTransition(
                sizeFactor: a, child: CheckTile(l[i], key: ValueKey(l[i]))),
          ),
        ),
      ]);
}

class Nd {
  final String n;
  final List<Nd> c;
  Nd(this.n, [this.c = const []]);
}

Widget tr(Nd d) => d.c.isEmpty
    ? ListTile(key: ObjectKey(d), title: Text(d.n))
    : ExpansionTile(key: ObjectKey(d), title: Text(d.n), children: [
        for (final x in d.c) tr(x)
      ]);

class K18 extends StatefulWidget {
  const K18({super.key});
  @override
  State<K18> createState() => _K18S();
}

class _K18S extends State<K18> {
  final r = [
    Nd('Одежда', [
      Nd('Мужская', [Nd('Куртки'), Nd('Брюки')]),
      Nd('Женская')
    ]),
    Nd('Обувь', [Nd('Кроссовки')]),
    Nd('Сумки'),
  ];
  @override
  Widget build(BuildContext context) => Column(children: [
        ElevatedButton(
            onPressed: () => setState(() => r.insert(0, r.removeLast())),
            child: const Text('Сдвинуть категории')),
        Expanded(child: ListView(children: [for (final d in r) tr(d)])),
      ]);
}

class K19 extends StatefulWidget {
  const K19({super.key});
  @override
  State<K19> createState() => _K19S();
}

class _K19S extends State<K19> {
  final c = PageController();
  Timer? t;
  List<String> d = ['Акция 1', 'Акция 2', 'Акция 3'];
  int v = 1;
  @override
  void initState() {
    super.initState();
    t = Timer.periodic(const Duration(seconds: 3), (_) {
      final n = ((c.page ?? 0).round() + 1) % d.length;
      c.animateToPage(n, duration: const Duration(milliseconds: 300), curve: Curves.ease);
    });
  }

  @override
  void dispose() {
    t?.cancel();
    c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Column(children: [
        SizedBox(
          height: 200,
          child: PageView(controller: c, children: [
            for (var i = 0; i < d.length; i++)
              Container(
                  key: ValueKey(d[i]),
                  color: Colors.primaries[i * 4],
                  child: Center(child: Text(d[i])))
          ]),
        ),
        ElevatedButton(
            onPressed: () => setState(() {
                  v++;
                  d = [for (var i = 1; i <= 3; i++) 'Акция $i (v$v)'];
                }),
            child: const Text('Обновить данные')),
      ]);
}

class K20 extends StatefulWidget {
  const K20({super.key});
  @override
  State<K20> createState() => _K20S();
}

class _K20S extends State<K20> {
  final m = [96, 97, 98, 99, 100];
  @override
  Widget build(BuildContext context) => Column(children: [
        Expanded(
          child: ListView(children: [
            TextButton(
                onPressed: () => setState(
                    () => m.insertAll(0, [for (var i = m.first - 5; i < m.first; i++) i])),
                child: const Text('Загрузить историю')),
            for (final i in m)
              Padding(
                  key: ValueKey(i),
                  padding: const EdgeInsets.all(8),
                  child: SelectableText('Сообщение $i'))
          ]),
        ),
        const Padding(
            padding: EdgeInsets.all(8),
            child: TextField(decoration: InputDecoration(labelText: 'Сообщение'))),
      ]);
}
