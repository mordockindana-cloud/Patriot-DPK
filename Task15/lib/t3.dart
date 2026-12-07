import 'dart:typed_data';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'common.dart';
import 'package:flutter/rendering.dart';

class TargetCoordinatesWidget extends StatelessWidget {
  final GlobalKey _buttonKey = GlobalKey();

  TargetCoordinatesWidget({super.key});

  void _printCoordinates() {
    final context = _buttonKey.currentContext;
    if (context != null) {
      final renderBox = context.findRenderObject() as RenderBox?;
      if (renderBox != null) {
        final offset = renderBox.localToGlobal(Offset.zero);
        final size = renderBox.size;
        print('Координаты кнопки: X=${offset.dx}, Y=${offset.dy}');
        print('Размеры кнопки: Ширина=${size.width}, Высота=${size.height}');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ElevatedButton(
            key: _buttonKey,
            onPressed: _printCoordinates,
            child: const Text('Вычислить координаты кнопки'),
          ),
        ],
      ),
    );
  }
}

class ReparentingDemo extends StatefulWidget {
  const ReparentingDemo({super.key});

  @override
  State<ReparentingDemo> createState() => _ReparentingDemoState();
}

class _ReparentingDemoState extends State<ReparentingDemo> {
  final GlobalKey _playerKey = GlobalKey();
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    final playerWidget = VideoPlayerPlaceholder(key: _playerKey);

    return Scaffold(
      body: Column(
        children: [
          if (!_isExpanded) playerWidget,
          const Spacer(),
          if (_isExpanded) playerWidget,
          ElevatedButton(
            onPressed: () => setState(() => _isExpanded = !_isExpanded),
            child: const Text('Переместить плеер'),
          ),
        ],
      ),
    );
  }
}

class VideoPlayerPlaceholder extends StatefulWidget {
  const VideoPlayerPlaceholder({super.key});

  @override
  State<VideoPlayerPlaceholder> createState() => _VideoPlayerPlaceholderState();
}

class _VideoPlayerPlaceholderState extends State<VideoPlayerPlaceholder> {
  int _secondsPlayed = 0;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black,
      padding: const EdgeInsets.all(16),
      child: Text(
        'Воспроизведение: $_secondsPlayed сек (State НЕ сбросился!)',
        style: const TextStyle(color: Colors.white),
      ),
    );
  }
}

class T31 extends StatelessWidget {
  final f = GlobalKey<FormState>();
  T31({super.key});
  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: f,
          child: Column(children: [
            for (final h in ['Имя', 'Email', 'Пароль'])
              TextFormField(
                  decoration: InputDecoration(labelText: h),
                  validator: (v) => v!.isEmpty ? 'Заполните поле' : null),
            ElevatedButton(
                onPressed: () => f.currentState!.validate(),
                child: const Text('Отправить')),
          ]),
        ),
      );
}

class T32 extends StatefulWidget {
  const T32({super.key});
  @override
  State<T32> createState() => _T32S();
}

class _T32S extends State<T32> {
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
            child: const Text('Показать подсказку'),
          ),
        ),
        if (o != null)
          Positioned(
            left: o!.dx,
            top: o!.dy - 50,
            width: z!.width,
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              Container(
                  color: Colors.black87,
                  padding: const EdgeInsets.all(8),
                  child: const Text('Подсказка', style: TextStyle(color: Colors.white))),
              const Icon(Icons.arrow_drop_down),
            ]),
          ),
      ]);
}

class T33 extends StatefulWidget {
  const T33({super.key});
  @override
  State<T33> createState() => _T33S();
}

class _T33S extends State<T33> {
  final k = GlobalKey();
  bool v = false;
  @override
  Widget build(BuildContext context) => Column(children: [
        Expanded(
          child: v
              ? Column(children: [Cnt(key: k)])
              : Row(children: [Cnt(key: k)]),
        ),
        ElevatedButton(
            onPressed: () => setState(() => v = !v),
            child: const Text('Row / Column')),
      ]);
}

class T34 extends StatefulWidget {
  const T34({super.key});
  @override
  State<T34> createState() => _T34S();
}

class _T34S extends State<T34> {
  final k = GlobalKey();
  Uint8List? img;
  Future<void> shot() async {
    final b = k.currentContext!.findRenderObject() as RenderRepaintBoundary;
    final i = await b.toImage();
    final d = await i.toByteData(format: ui.ImageByteFormat.png);
    setState(() => img = d!.buffer.asUint8List());
  }

  @override
  Widget build(BuildContext context) => Column(children: [
        RepaintBoundary(
          key: k,
          child: Container(
              color: Colors.amber,
              padding: const EdgeInsets.all(24),
              child: const Text('Снимок виджета')),
        ),
        ElevatedButton(onPressed: shot, child: const Text('Снять')),
        if (img != null) Image.memory(img!),
      ]);
}

class T35 extends StatelessWidget {
  final k = GlobalKey();
  T35({super.key});
  @override
  Widget build(BuildContext context) => Column(children: [
        Container(key: k, height: 50, color: Colors.red),
        Container(key: k, height: 50, color: Colors.blue),
      ]);
}
