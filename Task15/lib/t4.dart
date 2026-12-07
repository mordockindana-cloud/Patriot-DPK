import 'package:flutter/material.dart';
import 'common.dart';

class TabCatalogView extends StatelessWidget {
  const TabCatalogView({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      key: const PageStorageKey<String>('catalog_scroll_position'),
      itemCount: 100,
      itemBuilder: (context, index) => ListTile(title: Text('Товар #$index')),
    );
  }
}

Widget wrapThirdPartyWidget(Widget externalWidget, String id) {
  return KeyedSubtree(
    key: ValueKey(id),
    child: externalWidget,
  );
}

class T41 extends StatelessWidget {
  const T41({super.key});
  @override
  Widget build(BuildContext context) => DefaultTabController(
        length: 2,
        child: Column(children: [
          const TabBar(tabs: [Tab(text: 'Первая'), Tab(text: 'Вторая')]),
          Expanded(
            child: TabBarView(children: [
              for (final n in ['a', 'b'])
                ListView.builder(
                  key: PageStorageKey(n),
                  itemCount: 100,
                  itemBuilder: (c, i) => ListTile(title: Text('$n #$i')),
                )
            ]),
          ),
        ]),
      );
}

class Cin extends StatelessWidget {
  final int n;
  const Cin({super.key, this.n = 10});
  @override
  Widget build(BuildContext context) => ListView.builder(
        key: const PageStorageKey('v'),
        itemCount: n,
        itemBuilder: (c, i) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Padding(padding: const EdgeInsets.all(8), child: Text('Подборка $i')),
          SizedBox(
            height: 80,
            child: ListView.builder(
              key: PageStorageKey('h$i'),
              scrollDirection: Axis.horizontal,
              itemCount: 30,
              itemBuilder: (c, j) => Card(
                  child: Padding(
                      padding: const EdgeInsets.all(24), child: Text('$i-$j'))),
            ),
          ),
        ]),
      );
}

class T43 extends StatefulWidget {
  const T43({super.key});
  @override
  State<T43> createState() => _T43S();
}

class _T43S extends State<T43> {
  final ids = ['A', 'B', 'C'];
  @override
  Widget build(BuildContext context) => Column(children: [
        ElevatedButton(
            onPressed: () => setState(() => ids.insert(0, ids.removeLast())),
            child: const Text('Сдвинуть')),
        Expanded(
          child: ListView(children: [
            for (final i in ids) wrapThirdPartyWidget(CheckTile('График $i'), i)
          ]),
        ),
      ]);
}

class T44 extends StatefulWidget {
  const T44({super.key});
  @override
  State<T44> createState() => _T44S();
}

class _T44S extends State<T44> {
  BuildContext? x;
  String r = '-';
  @override
  Widget build(BuildContext context) => Column(children: [
        Row(children: [
          ElevatedButton(
              onPressed: () =>
                  setState(() => r = '${PageStorage.of(x!).readState(x!)}'),
              child: const Text('Прочитать')),
          Padding(padding: const EdgeInsets.all(8), child: Text(r)),
        ]),
        Expanded(
          child: SingleChildScrollView(
            key: const PageStorageKey('read'),
            child: Column(children: [
              Builder(builder: (c) {
                x = c;
                return const SizedBox.shrink();
              }),
              for (var i = 0; i < 100; i++) ListTile(title: Text('Строка $i'))
            ]),
          ),
        ),
      ]);
}

class T45 extends StatefulWidget {
  const T45({super.key});
  @override
  State<T45> createState() => _T45S();
}

class _T45S extends State<T45> {
  BuildContext? x;
  final cs = ScrollController();
  @override
  Widget build(BuildContext context) => Column(children: [
        ElevatedButton(
            onPressed: () {
              PageStorage.of(x!).writeState(x!, 0.0);
              cs.jumpTo(0);
            },
            child: const Text('В начало')),
        Expanded(
          child: SingleChildScrollView(
            key: const PageStorageKey('reset'),
            controller: cs,
            child: Column(children: [
              Builder(builder: (c) {
                x = c;
                return const SizedBox.shrink();
              }),
              for (var i = 0; i < 100; i++) ListTile(title: Text('Строка $i'))
            ]),
          ),
        ),
      ]);
}
