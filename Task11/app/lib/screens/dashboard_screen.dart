import 'package:material_ui/material_ui.dart';
import 'package:ui_kit/ui_kit.dart';

import '../app/platform_info.dart';
import 'blocks_screen.dart';
import 'codegen_screen.dart';
import 'licenses_screen.dart';
import 'native_screen.dart';
import 'semver_screen.dart';
import 'sources_screen.dart';

class _Lab {
  const _Lab(this.title, this.subtitle, this.icon, this.builder);

  final String title;
  final String subtitle;
  final IconData icon;
  final Widget Function() builder;
}

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  static const labs = <_Lab>[
    _Lab('Блоки 1–5 · 50 заданий', 'карта заданий, статусы, артефакты', Icons.checklist, BlocksScreen.new),
    _Lab('Тема 1 · SemVer', 'Диапазоны версий и каретка', Icons.rule, SemverScreen.new),
    _Lab('Тема 2 · Источники', 'path-пакеты монорепозитория', Icons.folder_copy, SourcesScreen.new),
    _Lab('Тема 4 · Кодогенерация', 'json_serializable и *.g.dart', Icons.code, CodegenScreen.new),
    _Lab('Тема 5 · Плагины', 'geolocator + shared_preferences', Icons.phone_android, NativeScreen.new),
    _Lab('Лицензии', 'showLicensePage и LicenseRegistry', Icons.description, LicensesScreen.new),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Dependency Lab')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Платформа: $platformLabel', style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 4),
                  Text(
                    'Нативный код плагинов: ${isMobileNative ? 'доступен' : 'недоступен'}',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
          for (final lab in labs) ...[
            LabCard(
              title: lab.title,
              subtitle: lab.subtitle,
              icon: lab.icon,
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(builder: (_) => lab.builder()),
              ),
            ),
            const SizedBox(height: 8),
          ],
        ],
      ),
    );
  }
}
