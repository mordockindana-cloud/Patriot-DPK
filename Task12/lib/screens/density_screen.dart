import 'package:material_ui/material_ui.dart';

import '../gen/assets.gen.dart';
import '../widgets/lab_widgets.dart';

class DensityScreen extends StatefulWidget {
  const DensityScreen({super.key});

  @override
  State<DensityScreen> createState() => _DensityScreenState();
}

class _DensityScreenState extends State<DensityScreen> {
  late Future<String> _resolved;
  bool _initialized = false;
  double _cacheWidth = 400;
  double _split = 0.5;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_initialized) return;
    _initialized = true;
    _resolved = AssetImage(Assets.images.banner.path)
        .obtainKey(createLocalImageConfiguration(context))
        .then((key) => key.name);
  }

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    final decodedKb = (_cacheWidth * _cacheWidth * 0.625 * 4) / 1024;

    return Scaffold(
      appBar: AppBar(title: const Text('Тема 1 · Плотности')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          SectionCard(
            title: 'Устройство',
            subtitle: 'Flutter выбирает файл по devicePixelRatio',
            child: Column(
              children: [
                InfoRow('devicePixelRatio', media.devicePixelRatio.toStringAsFixed(2)),
                InfoRow('Ширина экрана', '${media.size.width.toStringAsFixed(1)} px'),
                FutureBuilder<String>(
                  future: _resolved,
                  builder: (context, snapshot) => InfoRow(
                    'Загружен файл',
                    snapshot.data ?? 'определяем…',
                    mono: true,
                  ),
                ),
              ],
            ),
          ),
          const SectionCard(
            title: 'Баннер',
            subtitle: 'один путь — три физических файла',
            child: AspectRatio(
              aspectRatio: 2,
              child: Image(
                image: AssetImage('assets/images/banner.png'),
                fit: BoxFit.cover,
                width: double.infinity,
                frameBuilder: _frameBuilder,
                errorBuilder: _errorBuilder,
              ),
            ),
          ),
          SectionCard(
            title: 'cacheWidth и память',
            subtitle: 'декодируем тяжёлое фото в меньший буфер',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Assets.images.heavy.image(
                    width: double.infinity,
                    height: 140,
                    fit: BoxFit.cover,
                    cacheWidth: _cacheWidth.round(),
                  ),
                ),
                const SizedBox(height: 12),
                Text('cacheWidth: ${_cacheWidth.round()} px · буфер ≈ ${decodedKb.toStringAsFixed(0)} КБ'),
                Slider(
                  value: _cacheWidth,
                  min: 100,
                  max: 800,
                  divisions: 14,
                  label: '${_cacheWidth.round()} px',
                  onChanged: (value) => setState(() => _cacheWidth = value),
                ),
                const Text(
                  'Исходник 1600×1000. Без ограничения декодер держит в памяти около 6,1 МБ.',
                  style: TextStyle(fontSize: 12, color: Colors.black54),
                ),
              ],
            ),
          ),
          SectionCard(
            title: 'Круглый аватар',
            subtitle: 'AssetImage внутри CircleAvatar',
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(3),
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Color(0xFF3F51B5),
                  ),
                  child: CircleAvatar(
                    radius: 44,
                    backgroundImage: AssetImage(Assets.images.avatar.path),
                  ),
                ),
                const SizedBox(width: 16),
                const Expanded(
                  child: Text(
                    'Аватар тоже имеет версии 2.0x и 3.0x. '
                    'На экране с DPR 3.0 загрузится файл 288×288.',
                  ),
                ),
              ],
            ),
          ),
          SectionCard(
            title: 'Бесшовный паттерн',
            subtitle: 'ImageRepeat.repeat',
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: SizedBox(
                height: 90,
                width: double.infinity,
                child: Image.asset(
                  Assets.images.tile.path,
                  repeat: ImageRepeat.repeat,
                ),
              ),
            ),
          ),
          SectionCard(
            title: 'Сравнение «До / После»',
            subtitle: 'потяните ползунок',
            child: Column(
              children: [
                LayoutBuilder(
                  builder: (context, constraints) {
                    final width = constraints.maxWidth;
                    return ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: SizedBox(
                        height: 180,
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            Assets.images.before.image(fit: BoxFit.cover),
                            ClipRect(
                              child: Align(
                                alignment: Alignment.centerLeft,
                                widthFactor: _split,
                                child: SizedBox(
                                  width: width,
                                  height: 180,
                                  child: Assets.images.after.image(
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                            ),
                            Positioned(
                              left: width * _split - 1,
                              top: 0,
                              bottom: 0,
                              child: Container(width: 2, color: Colors.white),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
                Slider(
                  value: _split,
                  onChanged: (value) => setState(() => _split = value),
                ),
              ],
            ),
          ),
          SectionCard(
            title: 'Галерея с cacheHeight',
            subtitle: 'шесть картинок декодируются в 150 px по высоте',
            child: GridView.count(
              crossAxisCount: 3,
              mainAxisSpacing: 8,
              crossAxisSpacing: 8,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                for (final image in [
                  Assets.images.gallery1,
                  Assets.images.gallery2,
                  Assets.images.gallery3,
                  Assets.images.gallery4,
                  Assets.images.gallery5,
                  Assets.images.gallery6,
                ])
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: image.image(fit: BoxFit.cover, cacheHeight: 150),
                  ),
              ],
            ),
          ),
          const SectionCard(
            title: 'Безопасная ошибка пути',
            subtitle: 'errorBuilder вместо краша',
            child: Row(
              children: [
                Image(
                  image: AssetImage('assets/images/not_found.png'),
                  width: 56,
                  height: 56,
                  errorBuilder: _errorBuilder,
                ),
                SizedBox(width: 12),
                Expanded(
                  child: Text('Файла не существует, но интерфейс показывает заглушку.'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

Widget _frameBuilder(
  BuildContext context,
  Widget child,
  int? frame,
  bool wasSynchronouslyLoaded,
) {
  if (wasSynchronouslyLoaded || frame != null) return child;
  return const Center(child: CircularProgressIndicator());
}

Widget _errorBuilder(
  BuildContext context,
  Object error,
  StackTrace? stackTrace,
) {
  return Container(
    color: Colors.grey.shade200,
    alignment: Alignment.center,
    child: const Icon(Icons.broken_image, color: Colors.grey, size: 36),
  );
}
