import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import '../gen/assets.gen.dart';
import '../widgets/lab_widgets.dart';
import 'blocks_screen.dart';
import 'bundle_screen.dart';
import 'density_screen.dart';
import 'fonts_screen.dart';
import 'precache_screen.dart';
import 'vector_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final assetCount = Assets.images.values.length +
        Assets.icons.values.length +
        Assets.animations.values.length +
        Assets.data.values.length +
        Assets.audio.values.length +
        Assets.binary.values.length +
        Assets.archive.values.length;

    final labs = <_Lab>[
      _Lab('Блоки 1–5 · 50 заданий', 'карта заданий и статусы', Icons.checklist,
          () => const BlocksScreen()),
      _Lab('Тема 1 · Плотности экранов', '1.0x / 2.0x / 3.0x, cacheWidth, слайдер',
          Icons.photo_size_select_large, () => const DensityScreen()),
      _Lab('Тема 2 · SVG и Lottie', 'вектор, анимации, бейджи, перекраска',
          Icons.animation, () => const VectorScreen()),
      _Lab('Тема 3 · Шрифты', 'начертания, табличные цифры, fallback',
          Icons.text_fields, () => const FontsScreen()),
      _Lab('Тема 4 · rootBundle', 'JSON, CSV, бинарники, БД, ZIP',
          Icons.folder_open, () => const BundleScreen()),
      _Lab('Тема 5 · FlutterGen и precache', 'типобезопасные пути и прогрев кэша',
          Icons.bolt, () => const PrecacheScreen()),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Asset Lab · ПР №12')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  SvgPicture.asset(Assets.icons.logo.path, width: 72, height: 72),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Ресурсы приложения',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        const SizedBox(height: 4),
                        const Text('5 тем · 50 заданий · реальные ассеты'),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 6,
                          runSpacing: 6,
                          children: [
                            Chip(
                              label: Text('ассетов: $assetCount'),
                              visualDensity: VisualDensity.compact,
                            ),
                            const Chip(
                              label: Text('шрифтов: 2'),
                              visualDensity: VisualDensity.compact,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SectionCard(
            title: 'Как устроена лаборатория',
            subtitle: 'каждый экран — рабочая демонстрация темы',
            child: Text(
              'Ассеты лежат в assets/, объявлены в pubspec.yaml и доступны через '
              'rootBundle и сгенерированный класс Assets. Плотности 2.0x и 3.0x '
              'подхватываются Flutter автоматически.',
            ),
          ),
          for (final lab in labs)
            Card(
              clipBehavior: Clip.antiAlias,
              child: ListTile(
                leading: CircleAvatar(child: Icon(lab.icon)),
                title: Text(lab.title),
                subtitle: Text(lab.subtitle),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(builder: (_) => lab.builder()),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _Lab {
  const _Lab(this.title, this.subtitle, this.icon, this.builder);

  final String title;
  final String subtitle;
  final IconData icon;
  final Widget Function() builder;
}
