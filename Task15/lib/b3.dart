import 'dart:async';
import 'dart:typed_data';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'common.dart';

class Hole extends CustomPainter {
  final Rect r;
  Hole(this.r);
  @override
  void paint(Canvas c, Size s) => c.drawPath(
      Path.combine(
          PathOperation.difference,
          Path()..addRect(Offset.zero & s),
          Path()..addRRect(RRect.fromRectAndRadius(r.inflate(8), const Radius.circular(12)))),
      Paint()..color = Colors.black87);
  @override
  bool shouldRepaint(covariant CustomPainter o) => true;
}

class K21 extends StatefulWidget {
  const K21({super.key});
  @override
  State<K21> createState() => _K21S();
}

class _K21S extends State<K21> {
  final b = GlobalKey(), s = GlobalKey();
  Rect? r;
  @override
  Widget build(BuildContext context) => Stack(key: s, children: [
        Center(
            child: ElevatedButton(
                key: b, onPressed: () {}, child: const Text('Добавить в корзину'))),
        Positioned(
            bottom: 20,
            left: 20,
            child: ElevatedButton(
                onPressed: () => setState(() => r = lp(s, b) & b.currentContext!.size!),
                child: const Text('Показать туториал'))),
        if (r != null)
          Positioned.fill(
              child: GestureDetector(
                  onTap: () => setState(() => r = null),
                  child: CustomPaint(painter: Hole(r!)))),
      ]);
}

class K22 extends StatelessWidget {
  final f = GlobalKey<FormState>();
  K22({super.key});
  @override
  Widget build(BuildContext context) => Form(
        key: f,
        child: ListView(padding: const EdgeInsets.all(16), children: [
          for (var i = 1; i <= 3; i++)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(children: [
                  Text('Шаг $i'),
                  TextFormField(
                      decoration: InputDecoration(labelText: 'Ответ $i'),
                      validator: (v) => v!.isEmpty ? 'Заполните' : null),
                ]),
              ),
            ),
          ElevatedButton(
              onPressed: () => f.currentState!.validate(),
              child: const Text('Отправить')),
        ]),
      );
}

class K23 extends StatelessWidget {
  final f = GlobalKey<FormState>();
  final gk = [for (var i = 0; i < 10; i++) GlobalKey<FormFieldState<String>>()];
  K23({super.key});
  @override
  Widget build(BuildContext context) => Form(
        key: f,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(children: [
            for (var i = 0; i < 10; i++)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 30),
                child: TextFormField(
                    key: gk[i],
                    decoration: InputDecoration(labelText: 'Поле $i'),
                    validator: (v) => v!.isEmpty ? 'Заполните' : null),
              ),
            ElevatedButton(
                onPressed: () {
                  if (!f.currentState!.validate()) {
                    final g = gk.firstWhere((k) => k.currentState!.hasError);
                    Scrollable.ensureVisible(g.currentContext!);
                  }
                },
                child: const Text('Отправить')),
          ]),
        ),
      );
}

class K24 extends StatelessWidget {
  final k = GlobalKey();
  K24({super.key});
  @override
  Widget build(BuildContext context) => Center(
        child: GestureDetector(
          key: k,
          onTap: () {
            final rb = k.currentContext!.findRenderObject() as RenderBox;
            final p = rb.localToGlobal(Offset(0, rb.size.height));
            showMenu(
              context: context,
              position: RelativeRect.fromLTRB(p.dx, p.dy, MediaQuery.sizeOf(context).width - p.dx, 0),
              items: const [
                PopupMenuItem(child: Text('Изменить')),
                PopupMenuItem(child: Text('Удалить')),
              ],
            );
          },
          child: const Card(
              child: Padding(padding: EdgeInsets.all(40), child: Text('Карточка'))),
        ),
      );
}

class K25 extends StatefulWidget {
  const K25({super.key});
  @override
  State<K25> createState() => _K25S();
}

class _K25S extends State<K25> {
  final k = GlobalKey();
  Uint8List? p;
Future<void> save() async {
  final b = k.currentContext!.findRenderObject() as RenderRepaintBoundary;
  final i = await b.toImage(pixelRatio: 3);
  final d = await i.toByteData(format: ui.ImageByteFormat.png);
  setState(() => p = d!.buffer.asUint8List());
}

  @override
  Widget build(BuildContext context) => Column(children: [
        RepaintBoundary(
          key: k,
          child: Container(
              color: Colors.white,
              padding: const EdgeInsets.all(24),
              child: const Text('Иван Иванов\n+7 900 000-00-00')),
        ),
        ElevatedButton(onPressed: save, child: const Text('Сохранить в PNG')),
        if (p != null) Image.memory(p!),
      ]);
}

class Svc {
  static final k = GlobalKey<ScaffoldState>();
  static void open() => k.currentState!.openDrawer();
}

class K26 extends StatelessWidget {
  const K26({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
        key: Svc.k,
        drawer: const Drawer(child: Center(child: Text('Меню'))),
        body: Center(
            child: ElevatedButton(onPressed: Svc.open, child: const Text('Открыть меню'))),
      );
}

class K27 extends StatefulWidget {
  const K27({super.key});
  @override
  State<K27> createState() => _K27S();
}

class _K27S extends State<K27> {
  final s = GlobalKey(), p = GlobalKey(), c = GlobalKey();
  Offset? a, b;
  int n = 0;
  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Корзина'), actions: [
          Padding(padding: const EdgeInsets.all(16), child: Icon(Icons.shopping_cart, key: c))
        ]),
        body: Stack(key: s, children: [
          Center(
              child: ElevatedButton(
                  key: p,
                  onPressed: () => setState(() {
                        a = lp(s, p);
                        b = lp(s, c);
                        n++;
                      }),
                  child: const Text('Товар'))),
          if (a != null)
            TweenAnimationBuilder<Offset>(
              key: ValueKey(n),
              tween: Tween(begin: a!, end: b!),
              duration: const Duration(milliseconds: 600),
              builder: (x, o, _) => Positioned(
                  left: o.dx,
                  top: o.dy,
                  child: const Icon(Icons.circle, color: Colors.red, size: 20)),
            ),
        ]),
      );
}

class VPlayer extends StatefulWidget {
  const VPlayer({super.key});
  @override
  State<VPlayer> createState() => _VPlayerState();
}

class _VPlayerState extends State<VPlayer> {
  int s = 0;
  bool p = true;
  Timer? t;
  void pause() => setState(() => p = false);
  @override
  void initState() {
    super.initState();
    t = Timer.periodic(const Duration(seconds: 1), (_) {
      if (p) setState(() => s++);
    });
  }

  @override
  void dispose() {
    t?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Padding(
      padding: const EdgeInsets.all(16),
      child: Text('Воспроизведение: $s сек (${p ? "идёт" : "пауза"})'));
}

class K28 extends StatefulWidget {
  const K28({super.key});
  @override
  State<K28> createState() => _K28S();
}

class _K28S extends State<K28> {
  final k = GlobalKey<_VPlayerState>();
  @override
  Widget build(BuildContext context) => Column(children: [
        VPlayer(key: k),
        ElevatedButton(
            onPressed: () => k.currentState!.pause(), child: const Text('Пауза')),
      ]);
}

class Tri extends CustomPainter {
  @override
  void paint(Canvas c, Size s) => c.drawPath(
      Path()
        ..moveTo(0, 0)
        ..lineTo(s.width, 0)
        ..lineTo(s.width / 2, s.height)
        ..close(),
      Paint()..color = Colors.black87);
  @override
  bool shouldRepaint(covariant CustomPainter o) => false;
}

class K29 extends StatefulWidget {
  const K29({super.key});
  @override
  State<K29> createState() => _K29S();
}

class _K29S extends State<K29> {
  final b = GlobalKey(), s = GlobalKey();
  Offset? o;
  Size? z;
  @override
  Widget build(BuildContext context) => Stack(key: s, children: [
        Center(
            child: ElevatedButton(
                key: b,
                onPressed: () => setState(() {
                      o = lp(s, b);
                      z = b.currentContext!.size;
                    }),
                child: const Text('Кнопка'))),
        if (o != null)
          Positioned(
            left: o!.dx + z!.width / 2 - 60,
            top: o!.dy - 50,
            width: 120,
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              Container(
                  padding: const EdgeInsets.all(8),
                  color: Colors.black87,
                  child: const Text('Подсказка', style: TextStyle(color: Colors.white))),
              CustomPaint(size: const Size(16, 8), painter: Tri()),
            ]),
          ),
      ]);
}

class K30 extends StatefulWidget {
  const K30({super.key});
  @override
  State<K30> createState() => _K30S();
}

class _K30S extends State<K30> {
  final k = GlobalKey();
  double? h;
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback(
        (_) => setState(() => h = k.currentContext!.size!.height));
  }

  @override
  Widget build(BuildContext context) => Stack(children: [
        Offstage(child: SizedBox(width: 300, child: Text('Длинный отзыв ' * 20, key: k))),
        Center(child: Text('Высота отзыва: $h')),
      ]);
}
