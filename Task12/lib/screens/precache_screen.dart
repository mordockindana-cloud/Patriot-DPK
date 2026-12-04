import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import '../gen/assets.gen.dart';
import '../widgets/lab_widgets.dart';

class PrecacheScreen extends StatefulWidget {
  const PrecacheScreen({super.key});

  @override
  State<PrecacheScreen> createState() => _PrecacheScreenState();
}

class _PrecacheScreenState extends State<PrecacheScreen> {
  int? _heavyMs;
  int? _svgMs;
  String _svgStatus = 'не прогревался';
  int _batchDone = 0;
  bool _busy = false;

  Future<void> _precacheHeavy() async {
    setState(() => _busy = true);
    final watch = Stopwatch()..start();
    await precacheImage(Assets.images.heavy.provider(), context);
    watch.stop();
    if (!mounted) return;
    setState(() {
      _heavyMs = watch.elapsedMilliseconds;
      _busy = false;
    });
  }

  Future<void> _precacheSvg() async {
    setState(() => _busy = true);
    final watch = Stopwatch()..start();
    final info = await vg.loadPicture(
      SvgAssetLoader(Assets.icons.logo.path),
      context,
    );
    info.picture.dispose();
    watch.stop();
    if (!mounted) return;
    setState(() {
      _svgMs = watch.elapsedMilliseconds;
      _svgStatus = 'прогрет за ${_svgMs!} мс';
      _busy = false;
    });
  }

  Future<void> _batch() async {
    setState(() {
      _busy = true;
      _batchDone = 0;
    });
    final images = [
      Assets.images.gallery1,
      Assets.images.gallery2,
      Assets.images.gallery3,
      Assets.images.gallery4,
      Assets.images.gallery5,
      Assets.images.gallery6,
    ];
    for (final image in images) {
      await precacheImage(image.provider(), context);
      if (!mounted) return;
      setState(() => _batchDone++);
    }
    if (mounted) setState(() => _busy = false);
  }

  void _clearCache() {
    final cache = PaintingBinding.instance.imageCache;
    cache.clear();
    cache.clearLiveImages();
    setState(() {
      _heavyMs = null;
      _batchDone = 0;
    });
  }

  void _openHeavy() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => const _HeavyPreview()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    final cache = PaintingBinding.instance.imageCache;
    final adaptiveWidth = (media.size.width * media.devicePixelRatio / 2).round();

    return Scaffold(
      appBar: AppBar(title: const Text('Тема 5 · FlutterGen и precache')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          SectionCard(
            title: 'Типобезопасные пути',
            subtitle: 'FlutterGen сгенерировал класс Assets',
            child: Column(
              children: [
                InfoRow('Assets.images.banner.path', Assets.images.banner.path, mono: true),
                InfoRow('Assets.icons.logo.path', Assets.icons.logo.path, mono: true),
                InfoRow('Assets.data.faq', Assets.data.faq, mono: true),
                const SizedBox(height: 8),
                const Text(
                  'Опечатка в пути теперь ловится компилятором, а не в рантайме.',
                  style: TextStyle(fontSize: 12, color: Colors.black54),
                ),
              ],
            ),
          ),
          SectionCard(
            title: 'precacheImage',
            subtitle: 'тяжёлое фото 1600×1000',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    FilledButton.icon(
                      onPressed: _busy ? null : _precacheHeavy,
                      icon: const Icon(Icons.download_done),
                      label: const Text('Прогреть фото'),
                    ),
                    OutlinedButton.icon(
                      onPressed: _openHeavy,
                      icon: const Icon(Icons.open_in_new),
                      label: const Text('Открыть экран'),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(_heavyMs == null
                    ? 'Кэш не прогрет — при первом открытии будет белое мигание.'
                    : 'Изображение в кэше, прогрев занял $_heavyMs мс.'),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Assets.images.heavy.image(
                    height: 130,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
              ],
            ),
          ),
          SectionCard(
            title: 'precachePicture для SVG',
            subtitle: 'прогреваем векторный Picture',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    SvgPicture.asset(Assets.icons.logo.path, width: 48, height: 48),
                    const SizedBox(width: 12),
                    Expanded(child: Text('Статус: $_svgStatus')),
                  ],
                ),
                const SizedBox(height: 10),
                OutlinedButton.icon(
                  onPressed: _busy ? null : _precacheSvg,
                  icon: const Icon(Icons.bolt),
                  label: const Text('Прогреть SVG'),
                ),
              ],
            ),
          ),
          SectionCard(
            title: 'Пакетный прогрев',
            subtitle: '6 ключевых изображений при старте',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                LinearProgressIndicator(value: _batchDone / 6),
                const SizedBox(height: 8),
                Text('Прогрето: $_batchDone из 6'),
                const SizedBox(height: 8),
                OutlinedButton.icon(
                  onPressed: _busy ? null : _batch,
                  icon: const Icon(Icons.collections),
                  label: const Text('Прогреть галерею'),
                ),
              ],
            ),
          ),
          SectionCard(
            title: 'Кэш изображений',
            subtitle: 'imageCache в реальном времени',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                InfoRow('Занято', '${(cache.currentSizeBytes / 1024).toStringAsFixed(1)} КБ'),
                InfoRow('Картинок в кэше', '${cache.currentSize}'),
                InfoRow('Живых изображений', '${cache.liveImageCount}'),
                InfoRow('В очереди', '${cache.pendingImageCount}'),
                const SizedBox(height: 8),
                OutlinedButton.icon(
                  onPressed: _clearCache,
                  icon: const Icon(Icons.cleaning_services),
                  label: const Text('Очистить imageCache'),
                ),
              ],
            ),
          ),
          SectionCard(
            title: 'Адаптивный cacheWidth',
            subtitle: 'размер буфера зависит от экрана',
            child: Column(
              children: [
                InfoRow('Ширина экрана', '${media.size.width.toStringAsFixed(0)} px'),
                InfoRow('devicePixelRatio', media.devicePixelRatio.toStringAsFixed(2)),
                InfoRow('cacheWidth', '$adaptiveWidth px'),
                InfoRow('Ожидаемый буфер',
                    '${(adaptiveWidth * adaptiveWidth * 0.625 * 4 / 1048576).toStringAsFixed(2)} МБ'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _HeavyPreview extends StatelessWidget {
  const _HeavyPreview();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Тяжёлое фото')),
      body: InteractiveViewer(
        maxScale: 3,
        child: Center(
          child: Assets.images.heavy.image(
            width: double.infinity,
            fit: BoxFit.contain,
            frameBuilder: (context, child, frame, sync) {
              if (sync || frame != null) return child;
              return const Center(child: CircularProgressIndicator());
            },
          ),
        ),
      ),
    );
  }
}
