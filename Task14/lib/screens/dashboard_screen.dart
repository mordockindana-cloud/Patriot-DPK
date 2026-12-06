import 'package:material_ui/material_ui.dart';

import 'block1_screen.dart';
import 'block2_screen.dart';
import 'block3_screen.dart';
import 'block4_screen.dart';
import 'block5_screen.dart';
import 'blocks_screen.dart';
import 'practice_screen.dart';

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
        '25 закреплений · темы',
        'по 5 упражнений на каждую тему',
        Icons.school,
        () => const PracticeScreen(),
      ),
      _Lab(
        'Тема 1 · Контейнеры',
        'Container, Padding, Align, Stack, AspectRatio',
        Icons.crop_square,
        () => const Block1Screen(),
      ),
      _Lab(
        'Тема 2 · Row, Column, Wrap',
        'оси, Expanded, Spacer, слои и автоперенос',
        Icons.view_column,
        () => const Block2Screen(),
      ),
      _Lab(
        'Тема 3 · Списки и сетки',
        'ListView, GridView, SliverAppBar, скролл',
        Icons.grid_view,
        () => const Block3Screen(),
      ),
      _Lab(
        'Тема 4 · Интерактивность',
        'кнопки, InkWell, жесты, Draggable',
        Icons.touch_app,
        () => const Block4Screen(),
      ),
      _Lab(
        'Тема 5 · Формы',
        'TextFormField, валидация, Switch, Checkbox',
        Icons.fact_check,
        () => const Block5Screen(),
      ),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Standard Widgets Lab · ПР №14')),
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
                          'Стандартные виджеты',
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
                              label: Text('Layout'),
                              visualDensity: VisualDensity.compact,
                            ),
                            Chip(
                              label: Text('Scroll'),
                              visualDensity: VisualDensity.compact,
                            ),
                            Chip(
                              label: Text('Gestures'),
                              visualDensity: VisualDensity.compact,
                            ),
                            Chip(
                              label: Text('Forms'),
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
                'Ограничения спускаются вниз, размеры поднимаются вверх, '
                'позицию задаёт родитель. Экраны ниже показывают это правило '
                'на живых примерах: от контейнеров до форм и списков.',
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
