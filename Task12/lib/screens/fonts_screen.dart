import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../widgets/lab_widgets.dart';

class FontsScreen extends StatefulWidget {
  const FontsScreen({super.key});

  @override
  State<FontsScreen> createState() => _FontsScreenState();
}

class _FontsScreenState extends State<FontsScreen> {
  Timer? _timer;
  int _seconds = 0;
  String _family = 'BrandSans';

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted) return;
      setState(() => _seconds++);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String get _time {
    final h = (_seconds ~/ 3600).toString().padLeft(2, '0');
    final m = ((_seconds % 3600) ~/ 60).toString().padLeft(2, '0');
    final s = (_seconds % 60).toString().padLeft(2, '0');
    return '$h:$m:$s';
  }

  @override
  Widget build(BuildContext context) {
    final scaler = MediaQuery.textScalerOf(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Тема 3 · Шрифты')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const SectionCard(
            title: 'Семейство BrandSans',
            subtitle: 'три начертания и курсив из assets/fonts',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Light 300 · Ресурсы приложения',
                    style: TextStyle(fontFamily: 'BrandSans', fontWeight: FontWeight.w300, fontSize: 22)),
                Text('Regular 400 · Ресурсы приложения',
                    style: TextStyle(fontFamily: 'BrandSans', fontWeight: FontWeight.w400, fontSize: 22)),
                Text('Bold 700 · Ресурсы приложения',
                    style: TextStyle(fontFamily: 'BrandSans', fontWeight: FontWeight.w700, fontSize: 22)),
                Text('Italic · Ресурсы приложения',
                    style: TextStyle(fontFamily: 'BrandSans', fontStyle: FontStyle.italic, fontSize: 22)),
              ],
            ),
          ),
          SectionCard(
            title: 'Таймер и табличные цифры',
            subtitle: 'FontFeature.tabularFigures убирает дрожание',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _time,
                  style: const TextStyle(
                    fontFamily: 'BrandMono',
                    fontSize: 42,
                    fontFeatures: [FontFeature.tabularFigures()],
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Цифры фиксированной ширины: секунды не сдвигают соседние символы.',
                  style: TextStyle(fontSize: 12, color: Colors.black54),
                ),
              ],
            ),
          ),
          SectionCard(
            title: 'Масштаб системного текста',
            subtitle: 'MediaQuery.textScalerOf',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                InfoRow('scale(16)', scaler.scale(16).toStringAsFixed(1)),
                const Text(
                  'Этот текст масштабируется вместе с настройками доступности.',
                  textScaler: TextScaler.linear(1.3),
                ),
              ],
            ),
          ),
          SectionCard(
            title: 'Буквица',
            subtitle: 'Drop Cap на кастомном шрифте',
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Р',
                  style: TextStyle(
                    fontFamily: 'BrandSans',
                    fontWeight: FontWeight.w700,
                    fontSize: 64,
                    height: 0.9,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
                const SizedBox(width: 8),
                const Expanded(
                  child: Text(
                    'есурсы приложения — это не только картинки. Шрифты, '
                    'иконки и тексты тоже проходят через AssetBundle и '
                    'подчиняются тем же правилам сборки.',
                  ),
                ),
              ],
            ),
          ),
          SectionCard(
            title: 'Градиент на тексте',
            subtitle: 'ShaderMask поверх кастомного шрифта',
            child: ShaderMask(
              shaderCallback: (bounds) => const LinearGradient(
                colors: [Color(0xFF3F51B5), Color(0xFF009688)],
              ).createShader(bounds),
              child: const Text(
                'ASSET LAB',
                style: TextStyle(
                  fontFamily: 'BrandSans',
                  fontSize: 40,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                  letterSpacing: 2,
                ),
              ),
            ),
          ),
          const SectionCard(
            title: 'Премиум-карта',
            subtitle: 'letterSpacing 4.0',
            child: Text(
              'PREMIUM MEMBER',
              style: TextStyle(
                fontFamily: 'BrandSans',
                fontWeight: FontWeight.w700,
                letterSpacing: 4,
                fontSize: 18,
              ),
            ),
          ),
          const SectionCard(
            title: 'Font fallback',
            subtitle: 'кириллица, греческий, иероглифы, арабица',
            child: Text(
              'Привет · Γειά σου · 你好 · مرحبا',
              style: TextStyle(
                fontFamily: 'BrandSans',
                fontSize: 22,
                fontFamilyFallback: ['BrandMono', 'Roboto', 'Arial'],
              ),
            ),
          ),
          SectionCard(
            title: 'Селектор шрифтов читалки',
            subtitle: 'переключение гарнитуры во время работы',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SegmentedButton<String>(
                  segments: const [
                    ButtonSegment(value: 'BrandSans', label: Text('Sans')),
                    ButtonSegment(value: 'BrandMono', label: Text('Mono')),
                    ButtonSegment(value: 'Georgia', label: Text('Serif')),
                  ],
                  selected: {_family},
                  onSelectionChanged: (value) =>
                      setState(() => _family = value.first),
                ),
                const SizedBox(height: 12),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    'Глава 1. Ресурсы приложения.\n\n'
                    'Ассеты упаковываются в AssetBundle, а шрифты описываются '
                    'в манифесте и доступны без сетевых запросов.',
                    style: TextStyle(fontFamily: _family, fontSize: 16, height: 1.5),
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
