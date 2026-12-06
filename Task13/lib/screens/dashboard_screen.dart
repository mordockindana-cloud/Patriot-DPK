import 'package:material_ui/material_ui.dart';

import 'block1_screen.dart';
import 'block2_screen.dart';
import 'block3_screen.dart';
import 'block4_screen.dart';
import 'block5_screen.dart';
import 'blocks_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final labs = <_Lab>[
      _Lab(
        '50 заданий · карта',
        '5 блоков и статусы',
        Icons.checklist,
        () => const BlocksScreen(),
      ),
      _Lab(
        'Тема 1 · StatelessWidget',
        'визитка, рейтинг, карточки, empty state',
        Icons.dashboard_customize,
        () => const Block1Screen(),
      ),
      _Lab(
        'Тема 2 · StatefulWidget',
        'таймеры, поля, фокус и жизненный цикл',
        Icons.timer,
        () => const Block2Screen(),
      ),
      _Lab(
        'Тема 3 · BuildContext',
        'темы, диалоги, MediaQuery, маршруты',
        Icons.account_tree,
        () => const Block3Screen(),
      ),
      _Lab(
        'Тема 4 · Keys',
        'ValueKey, GlobalKey, ObjectKey, UniqueKey',
        Icons.key,
        () => const Block4Screen(),
      ),
      _Lab(
        'Тема 5 · Scaffold',
        'SliverAppBar, Drawer, FAB, вложенный Navigator',
        Icons.phone_android,
        () => const Block5Screen(),
      ),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Widgets Lab · ПР №13')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  const CircleAvatar(
                    radius: 34,
                    child: Icon(Icons.widgets, size: 34),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Система виджетов',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        const SizedBox(height: 4),
                        const Text('5 тем · 50 заданий · только Flutter SDK'),
                        const SizedBox(height: 8),
                        const Wrap(
                          spacing: 6,
                          runSpacing: 6,
                          children: [
                            Chip(
                              label: Text('3 дерева'),
                              visualDensity: VisualDensity.compact,
                            ),
                            Chip(
                              label: Text('50 заданий'),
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
          const Card(
            margin: EdgeInsets.only(bottom: 12),
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                'Widget — план, Element — скелет, RenderObject — геометрия. '
                'Экраны ниже показывают жизненный цикл, BuildContext и работу ключей '
                'на реальных интерактивных примерах.',
              ),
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
                onTap: () => Navigator.of(
                  context,
                ).push(MaterialPageRoute<void>(builder: (_) => lab.builder())),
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
