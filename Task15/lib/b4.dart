import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'common.dart';

class K31 extends StatefulWidget {
  const K31({super.key});
  @override
  State<K31> createState() => _K31S();
}

class _K31S extends State<K31> {
  final k = GlobalKey();
  final c = ScrollController();
  bool pip = false;
  @override
  void initState() {
    super.initState();
    c.addListener(() {
      final v = c.offset > 200;
      if (v != pip) setState(() => pip = v);
    });
  }

  @override
  Widget build(BuildContext context) => Stack(children: [
        ListView(controller: c, children: [
          SizedBox(height: 200, child: pip ? null : Watch(key: k, label: 'Видео')),
          for (var i = 0; i < 30; i++) ListTile(title: Text('Строка $i'))
        ]),
        if (pip)
          Positioned(
              right: 8,
              bottom: 8,
              width: 180,
              child: Card(child: Watch(key: k, label: 'Видео'))),
      ]);
}

class K32 extends StatelessWidget {
  final k = GlobalKey();
  K32({super.key});
  @override
  Widget build(BuildContext context) => LayoutBuilder(builder: (c, bx) {
        final f = Column(mainAxisSize: MainAxisSize.min, key: k, children: [
          CheckTile('Фильтр 1'),
          CheckTile('Фильтр 2'),
          CheckTile('Фильтр 3'),
        ]);
        final body = const Center(child: Text('Содержимое'));
        return bx.maxWidth > 500
            ? Row(children: [SizedBox(width: 250, child: f), Expanded(child: body)])
            : Column(children: [Expanded(child: body), f]);
      });
}

class K33 extends StatelessWidget {
  const K33({super.key});
  @override
  Widget build(BuildContext context) => ListView(children: [
        for (var i = 0; i < 4; i++)
          ListTile(
            leading: Hero(
                tag: ValueKey(i),
                child: Container(width: 50, height: 70, color: Colors.primaries[i * 3])),
            title: Text('Книга $i'),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => Scaffold(
                  appBar: AppBar(),
                  body: Center(
                      child: Hero(
                          tag: ValueKey(i),
                          child: Container(width: 200, height: 280, color: Colors.primaries[i * 3]))),
                ),
              ),
            ),
          )
      ]);
}

class K34 extends StatefulWidget {
  const K34({super.key});
  @override
  State<K34> createState() => _K34S();
}

class _K34S extends State<K34> {
  final ks = List.generate(6, (_) => GlobalKey());
  bool g = false;
  Widget im(int i) =>
      Image.network('https://picsum.photos/seed/$i/200', key: ks[i], fit: BoxFit.cover);
  @override
  Widget build(BuildContext context) => Column(children: [
        ElevatedButton(
            onPressed: () => setState(() => g = !g),
            child: Text(g ? 'Список' : 'Таблица')),
        Expanded(
          child: g
              ? GridView.count(crossAxisCount: 3, children: [for (var i = 0; i < 6; i++) im(i)])
              : ListView(children: [
                  for (var i = 0; i < 6; i++) SizedBox(height: 100, child: im(i))
                ]),
        ),
      ]);
}

class Cr extends StatefulWidget {
  const Cr({super.key});
  @override
  State<Cr> createState() => _CrS();
}

class _CrS extends State<Cr> {
  double m = 12;
  @override
  Widget build(BuildContext context) => Column(children: [
        const TextField(decoration: InputDecoration(labelText: 'Сумма кредита')),
        Slider(
            value: m,
            min: 1,
            max: 60,
            divisions: 59,
            label: '${m.round()}',
            onChanged: (v) => setState(() => m = v)),
        Text('Срок: ${m.round()} мес.'),
      ]);
}

class K35 extends StatefulWidget {
  const K35({super.key});
  @override
  State<K35> createState() => _K35S();
}

class _K35S extends State<K35> {
  Key k = UniqueKey();
  Timer? t;
  void arm() {
    t?.cancel();
    t = Timer(const Duration(minutes: 2), () => setState(() => k = UniqueKey()));
  }

  @override
  void initState() {
    super.initState();
    arm();
  }

  @override
  void dispose() {
    t?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Listener(
        behavior: HitTestBehavior.translucent,
        onPointerDown: (_) => arm(),
        child: Padding(padding: const EdgeInsets.all(16), child: Cr(key: k)),
      );
}

class K36 extends StatefulWidget {
  const K36({super.key});
  @override
  State<K36> createState() => _K36S();
}

class _K36S extends State<K36> {
  final k = GlobalKey();
  bool pin = false;
  Widget get ed => Padding(
      padding: const EdgeInsets.all(8),
      child: TextField(key: k, decoration: const InputDecoration(labelText: 'Ваш комментарий')));
  @override
  Widget build(BuildContext context) => Column(children: [
        ElevatedButton(
            onPressed: () => setState(() => pin = !pin),
            child: const Text('Переместить поле')),
        Expanded(
          child: SingleChildScrollView(
            child: Column(children: [
              if (!pin) ed,
              for (var i = 0; i < 15; i++) ListTile(title: Text('Комментарий $i'))
            ]),
          ),
        ),
        if (pin) ed,
      ]);
}

class K37 extends StatefulWidget {
  const K37({super.key});
  @override
  State<K37> createState() => _K37S();
}

class _K37S extends State<K37> {
  final t = [for (var i = 1; i <= 16; i++) i % 16];
  bool adj(int i, int e) =>
      (i % 4 == e % 4 && (i - e).abs() == 4) || (i ~/ 4 == e ~/ 4 && (i - e).abs() == 1);
  @override
  void initState() {
    super.initState();
    final r = Random();
    for (var n = 0; n < 300; n++) {
      final e = t.indexOf(0);
      final o = [for (var i = 0; i < 16; i++) if (adj(i, e)) i];
      final i = o[r.nextInt(o.length)];
      t[e] = t[i];
      t[i] = 0;
    }
  }

  @override
  Widget build(BuildContext context) {
    final w = [for (var i = 0; i < 16; i++) t[i] == (i + 1) % 16].every((b) => b);
    return Column(children: [
      Text(w ? 'Победа!' : 'Соберите по порядку'),
      Expanded(
        child: GridView.count(crossAxisCount: 4, children: [
          for (final v in t)
            v == 0
                ? SizedBox(key: ValueKey(v))
                : Padding(
                    key: ValueKey(v),
                    padding: const EdgeInsets.all(4),
                    child: ElevatedButton(
                      onPressed: () => setState(() {
                        final i = t.indexOf(v), e = t.indexOf(0);
                        if (adj(i, e)) {
                          t[e] = v;
                          t[i] = 0;
                        }
                      }),
                      child: Text('$v'),
                    ),
                  )
        ]),
      ),
    ]);
  }
}

class K38 extends StatefulWidget {
  const K38({super.key});
  @override
  State<K38> createState() => _K38S();
}

class _K38S extends State<K38> {
  Key k = UniqueKey();
  @override
  Widget build(BuildContext context) => GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => setState(() => k = UniqueKey()),
        child: Center(
          child: TweenAnimationBuilder<double>(
            key: k,
            tween: Tween<double>(begin: 0, end: 1),
            duration: const Duration(seconds: 2),
            builder: (c, v, _) => Icon(Icons.celebration,
                size: 40 + 160 * v, color: Color.lerp(Colors.yellow, Colors.red, v)),
          ),
        ),
      );
}

class K39 extends StatefulWidget {
  const K39({super.key});
  @override
  State<K39> createState() => _K39S();
}

class _K39S extends State<K39> {
  double v = .5;
  @override
  Widget build(BuildContext context) => Column(children: [
        Expanded(
          child: LayoutBuilder(
            builder: (c, bx) => Stack(children: [
              Container(color: Colors.red.shade100, child: const Center(child: Cnt())),
              ClipRect(
                child: Align(
                  alignment: Alignment.centerLeft,
                  widthFactor: v,
                  child: SizedBox(
                    width: bx.maxWidth,
                    height: bx.maxHeight,
                    child: Container(color: Colors.blue.shade100, child: const Center(child: Cnt())),
                  ),
                ),
              ),
            ]),
          ),
        ),
        Slider(value: v, onChanged: (x) => setState(() => v = x)),
      ]);
}

class K40 extends StatefulWidget {
  const K40({super.key});
  @override
  State<K40> createState() => _K40S();
}

class _K40S extends State<K40> {
  final k = GlobalKey();
  bool m = false;
  Widget get d => TextField(
      key: k,
      maxLines: 3,
      decoration: const InputDecoration(border: OutlineInputBorder(), labelText: 'Черновик'));
  @override
  Widget build(BuildContext context) => DefaultTabController(
        length: 2,
        child: Builder(builder: (c) {
          final t = DefaultTabController.of(c);
          return Column(children: [
            const TabBar(tabs: [Tab(text: 'Первая'), Tab(text: 'Вторая')]),
            ElevatedButton(
                onPressed: () {
                  setState(() => m = !m);
                  t.animateTo(m ? 1 : 0);
                },
                child: const Text('Переместить черновик')),
            Expanded(
              child: AnimatedBuilder(
                animation: t,
                builder: (_, __) => IndexedStack(index: t.index, children: [
                  Column(children: [if (!m) d]),
                  Column(children: [if (m) d]),
                ]),
              ),
            ),
          ]);
        }),
      );
}
