import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'common.dart';

class K1 extends StatefulWidget {
  const K1({super.key});
  @override
  State<K1> createState() => _K1S();
}

class _K1S extends State<K1> {
  final l = [for (var i = 1; i <= 6; i++) 'Покупка $i'];
  @override
  Widget build(BuildContext context) => ListView(children: [
        for (final s in l)
          CheckTile(s, key: ValueKey(s), onDelete: () => setState(() => l.remove(s)))
      ]);
}

class K2 extends StatefulWidget {
  const K2({super.key});
  @override
  State<K2> createState() => _K2S();
}

class _K2S extends State<K2> {
  final l = [30, 10, 20];
  @override
  Widget build(BuildContext context) => Column(children: [
        ElevatedButton(
            onPressed: () => setState(() => l.sort()),
            child: const Text('Сортировать по времени')),
        for (final s in l) Watch(key: ValueKey(s), label: 'Таймер $s', start: s),
      ]);
}

class K3 extends StatefulWidget {
  const K3({super.key});
  @override
  State<K3> createState() => _K3S();
}

class _K3S extends State<K3> {
  int n = 3;
  final l = [1, 2, 3];
  @override
  Widget build(BuildContext context) => Column(children: [
        Expanded(
          child: ListView(children: [
            for (final i in l)
              Row(key: ValueKey(i), children: [
                Expanded(
                  child: TextField(
                    keyboardType: TextInputType.phone,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    decoration: InputDecoration(labelText: 'Телефон $i'),
                  ),
                ),
                IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () => setState(() => l.remove(i))),
              ])
          ]),
        ),
        ElevatedButton(
            onPressed: () => setState(() => l.add(++n)),
            child: const Text('Добавить')),
      ]);
}

class Stars extends StatefulWidget {
  const Stars({super.key});
  @override
  State<Stars> createState() => _StarsS();
}

class _StarsS extends State<Stars> {
  int r = 0;
  @override
  Widget build(BuildContext context) => Row(mainAxisSize: MainAxisSize.min, children: [
        for (var i = 1; i <= 5; i++)
          GestureDetector(
              onTap: () => setState(() => r = i),
              child: Icon(i <= r ? Icons.star : Icons.star_border))
      ]);
}

class K4 extends StatefulWidget {
  const K4({super.key});
  @override
  State<K4> createState() => _K4S();
}

class _K4S extends State<K4> {
  bool even = false;
  @override
  Widget build(BuildContext context) => Column(children: [
        SwitchListTile(
            title: const Text('Только чётные'),
            value: even,
            onChanged: (v) => setState(() => even = v)),
        Expanded(
          child: ListView(children: [
            for (var i = 1; i <= 10; i++)
              if (!even || i.isEven)
                ListTile(
                    key: ValueKey(i),
                    title: Text('Товар $i'),
                    trailing: const Stars())
          ]),
        ),
      ]);
}

class K5 extends StatefulWidget {
  const K5({super.key});
  @override
  State<K5> createState() => _K5S();
}

class _K5S extends State<K5> {
  final l = [for (var i = 1; i <= 8; i++) 'Статья $i'];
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
            for (final s in l)
              if (s.toLowerCase().contains(q.toLowerCase()))
                ExpansionTile(
                    key: ValueKey(s),
                    title: Text(s),
                    children: [ListTile(title: Text('Текст: $s'))])
          ]),
        ),
      ]);
}

class Blk extends StatefulWidget {
  final Color c;
  const Blk({super.key, required this.c});
  @override
  State<Blk> createState() => _BlkS();
}

class _BlkS extends State<Blk> {
  bool big = false;
  @override
  Widget build(BuildContext context) => GestureDetector(
        onTap: () => setState(() => big = !big),
        child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            height: big ? 100 : 50,
            margin: const EdgeInsets.all(4),
            color: widget.c),
      );
}

class K6 extends StatefulWidget {
  const K6({super.key});
  @override
  State<K6> createState() => _K6S();
}

class _K6S extends State<K6> {
  final l = [0, 1, 2, 3];
  @override
  Widget build(BuildContext context) => ListView(children: [
        ElevatedButton(
            onPressed: () => setState(() {
                  final t = l[0];
                  l[0] = l[3];
                  l[3] = t;
                }),
            child: const Text('Поменять первый и последний')),
        for (final i in l) Blk(key: ValueKey(i), c: Colors.primaries[i * 4]),
      ]);
}

class K7 extends StatefulWidget {
  const K7({super.key});
  @override
  State<K7> createState() => _K7S();
}

class _K7S extends State<K7> {
  int n = 1;
  final l = [1];
  @override
  Widget build(BuildContext context) => ListView(children: [
        ElevatedButton(
            onPressed: () => setState(() => l.insert(0, ++n)),
            child: const Text('Добавить поле')),
        for (final i in l)
          Padding(
            key: ValueKey(i),
            padding: const EdgeInsets.all(8),
            child: TextField(maxLength: 20, decoration: InputDecoration(labelText: 'Поле $i')),
          )
      ]);
}

class Dlv extends StatefulWidget {
  const Dlv({super.key});
  @override
  State<Dlv> createState() => _DlvS();
}

class _DlvS extends State<Dlv> {
  int v = 0;
  @override
  Widget build(BuildContext context) => Wrap(children: [
        for (var i = 0; i < 3; i++)
          Padding(
            padding: const EdgeInsets.all(4),
            child: ChoiceChip(
                label: Text(['Курьер', 'Самовывоз', 'Почта'][i]),
                selected: v == i,
                onSelected: (_) => setState(() => v = i)),
          )
      ]);
}

class K8 extends StatefulWidget {
  const K8({super.key});
  @override
  State<K8> createState() => _K8S();
}

class _K8S extends State<K8> {
  int a = 0;
  @override
  Widget build(BuildContext context) => Column(children: [
        DropdownButton<int>(
          value: a,
          items: const [
            DropdownMenuItem(value: 0, child: Text('Дом')),
            DropdownMenuItem(value: 1, child: Text('Работа')),
          ],
          onChanged: (v) => setState(() => a = v!),
        ),
        if (a == 1) const Text('Адрес изменён'),
        const Dlv(key: ValueKey('dlv')),
      ]);
}

class Prog extends StatefulWidget {
  final String t;
  const Prog(this.t, {super.key});
  @override
  State<Prog> createState() => _ProgS();
}

class _ProgS extends State<Prog> {
  int s = 0;
  Timer? t;
  @override
  void initState() {
    super.initState();
    t = Timer.periodic(const Duration(milliseconds: 500), (_) => setState(() => s = (s + 1) % 61));
  }

  @override
  void dispose() {
    t?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ListTile(
      title: Text(widget.t), subtitle: LinearProgressIndicator(value: s / 60));
}

class K9 extends StatefulWidget {
  const K9({super.key});
  @override
  State<K9> createState() => _K9S();
}

class _K9S extends State<K9> {
  final l = ['Песня 1', 'Песня 2', 'Песня 3'];
  @override
  Widget build(BuildContext context) => Column(children: [
        ElevatedButton(
            onPressed: () => setState(() {
                  if (l.isNotEmpty) l.removeAt(0);
                }),
            child: const Text('Удалить первую')),
        for (final s in l) Prog(s, key: ValueKey(s)),
      ]);
}

class Sw extends StatefulWidget {
  final String t;
  const Sw(this.t, {super.key});
  @override
  State<Sw> createState() => _SwS();
}

class _SwS extends State<Sw> {
  bool v = false;
  @override
  Widget build(BuildContext context) => SwitchListTile(
      title: Text(widget.t), value: v, onChanged: (x) => setState(() => v = x));
}

class K10 extends StatefulWidget {
  const K10({super.key});
  @override
  State<K10> createState() => _K10S();
}

class _K10S extends State<K10> {
  bool ru = true;
  @override
  Widget build(BuildContext context) => Column(children: [
        TextButton(
            onPressed: () => setState(() => ru = !ru),
            child: Text(ru ? 'English' : 'Русский')),
        Sw(ru ? 'Push-уведомления' : 'Push notifications', key: const ValueKey('push')),
        Sw(ru ? 'Звук' : 'Sound', key: const ValueKey('sound')),
      ]);
}
