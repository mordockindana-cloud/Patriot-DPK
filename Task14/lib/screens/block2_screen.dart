import 'package:material_ui/material_ui.dart';

import '../widgets/lab_widgets.dart';

class Block2Screen extends StatelessWidget {
  const Block2Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Тема 2 · Row, Column, Stack, Wrap')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          _ThemeHeader(),
          SectionCard(
            title: '11. Чат-сообщение переменной ширины',
            subtitle: 'ConstrainedBox + выравнивание по краям',
            child: _Demo11(),
          ),
          SectionCard(
            title: '12. Строка статуса рейса',
            subtitle: 'Expanded + Divider',
            child: _Demo12(),
          ),
          SectionCard(
            title: '13. Сетка выбора времени доставки',
            subtitle: 'Wrap + ChoiceChip',
            child: _Demo13(),
          ),
          SectionCard(
            title: '14. Строка с обрезкой текста',
            subtitle: 'Expanded + TextOverflow.ellipsis',
            child: _Demo14(),
          ),
          SectionCard(
            title: '15. Карточка отзыва со звездами',
            subtitle: 'Row + Spacer',
            child: _Demo15(),
          ),
          SectionCard(
            title: '16. Равномерное распределение 4 кнопок',
            subtitle: 'MainAxisAlignment.spaceEvenly',
            child: _Demo16(),
          ),
          SectionCard(
            title: '17. Колонка с прижатием по левому краю',
            subtitle: 'CrossAxisAlignment.start',
            child: _Demo17(),
          ),
          SectionCard(
            title: '18. Индикатор этапов заказа',
            subtitle: 'Row + Expanded-линии',
            child: _Demo18(),
          ),
          SectionCard(
            title: '19. Сложный бейдж скидки',
            subtitle: 'Wrap + выравнивание по низу',
            child: _Demo19(),
          ),
          SectionCard(
            title: '20. Список характеристик автомобиля',
            subtitle: 'Row + VerticalDivider',
            child: _Demo20(),
          ),
        ],
      ),
    );
  }
}

class _ThemeHeader extends StatelessWidget {
  const _ThemeHeader();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Тема 2 · Row, Column, Stack, Wrap',
              style: theme.textTheme.titleMedium,
            ),
            const SizedBox(height: 6),
            const Text(
              'MainAxisAlignment распределяет по главной оси, CrossAxisAlignment — по поперечной. Expanded забирает всё свободное место, Flexible — только нужное, Spacer — пустая пружина. Wrap переносит элементы на новую строку.',
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                for (final label in const [
                  'Spacer в Row',
                  '25% / 75%',
                  'Overflow → Expanded',
                  'Stack + Positioned.fill',
                  '12 тегов в Wrap',
                ])
                  Chip(
                    label: Text(label, style: theme.textTheme.bodySmall),
                    labelPadding: const EdgeInsets.symmetric(horizontal: 4),
                    visualDensity: VisualDensity.compact,
                    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _Demo11 extends StatelessWidget {
  const _Demo11();

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final maxWidth = MediaQuery.sizeOf(context).width * 0.75;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: maxWidth),
            child: Container(
              padding: const EdgeInsets.fromLTRB(12, 10, 12, 8),
              decoration: BoxDecoration(
                color: scheme.surfaceContainerHighest,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(16),
                  topRight: Radius.circular(16),
                  bottomRight: Radius.circular(16),
                  bottomLeft: Radius.circular(4),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Добрый день! Да, конечно.',
                    style: TextStyle(color: scheme.onSurface),
                  ),
                  const SizedBox(height: 2),
                  Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      '09:41',
                      style: textTheme.bodySmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Align(
          alignment: Alignment.centerRight,
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: maxWidth),
            child: Container(
              padding: const EdgeInsets.fromLTRB(12, 10, 12, 8),
              decoration: BoxDecoration(
                color: scheme.primary,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(16),
                  topRight: Radius.circular(16),
                  bottomRight: Radius.circular(4),
                  bottomLeft: Radius.circular(16),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Подскажите, пожалуйста, во сколько завтра начинается встреча и где удобнее встретиться?',
                    style: TextStyle(color: scheme.onPrimary),
                  ),
                  const SizedBox(height: 2),
                  Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      '09:42',
                      style: textTheme.bodySmall?.copyWith(
                        color: scheme.onPrimary.withValues(alpha: 0.8),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        const DemoCaption(
          'Пузыри выровнены по краям, а ConstrainedBox не даёт им растянуться шире 75% экрана.',
        ),
      ],
    );
  }
}

class _Demo12 extends StatelessWidget {
  const _Demo12();

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final muted = textTheme.bodySmall?.copyWith(
      color: Theme.of(context).colorScheme.onSurfaceVariant,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text('07:40', style: textTheme.titleMedium),
            const SizedBox(width: 6),
            Text('SVO', style: muted),
            const SizedBox(width: 10),
            Expanded(
              child: Row(
                children: [
                  const Expanded(child: Divider(height: 1, thickness: 1)),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 6),
                    child: Icon(Icons.flight, size: 18),
                  ),
                  const Expanded(child: Divider(height: 1, thickness: 1)),
                ],
              ),
            ),
            const SizedBox(width: 10),
            Text('10:15', style: textTheme.titleMedium),
            const SizedBox(width: 6),
            Text('LED', style: muted),
          ],
        ),
        const DemoCaption(
          'Expanded по бокам от иконки делит свободное место пополам, а время и коды аэропортов остаются компактными.',
        ),
      ],
    );
  }
}

class _Demo13 extends StatefulWidget {
  const _Demo13();

  @override
  State<_Demo13> createState() => _Demo13State();
}

class _Demo13State extends State<_Demo13> {
  static const _slots = [
    '09:00–11:00',
    '11:00–13:00',
    '13:00–15:00',
    '15:00–17:00',
    '17:00–19:00',
    '19:00–21:00',
  ];

  int _selected = 2;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (var i = 0; i < _slots.length; i++)
              ChoiceChip(
                label: Text(_slots[i]),
                selected: _selected == i,
                onSelected: (_) => setState(() => _selected = i),
              ),
          ],
        ),
        DemoCaption(
          'Выбрано: ${_slots[_selected]}. Wrap переносит чипы, а индекс выбранного слота хранится в состоянии.',
        ),
      ],
    );
  }
}

class _Demo14 extends StatelessWidget {
  const _Demo14();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            const Expanded(
              child: Text(
                'Смартфон Samsung Galaxy S24 Ultra 12/512 ГБ, титан',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const SizedBox(width: 8),
            const SizedBox(
              width: 90,
              child: Text(
                '12 990 ₽',
                textAlign: TextAlign.right,
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
        const DemoCaption(
          'Expanded сжимает название, а TextOverflow.ellipsis заменяет хвост многоточием. Цена в SizedBox(width: 90) не сдвигается.',
        ),
      ],
    );
  }
}

class _Demo15 extends StatelessWidget {
  const _Demo15();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text('Анна Ковалёва', style: theme.textTheme.titleSmall),
            const Spacer(),
            Text(
              '12 мая',
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        const Row(
          children: [
            Icon(Icons.star, size: 18, color: Colors.amber),
            Icon(Icons.star, size: 18, color: Colors.amber),
            Icon(Icons.star, size: 18, color: Colors.amber),
            Icon(Icons.star, size: 18, color: Colors.amber),
            Icon(Icons.star_half, size: 18, color: Colors.amber),
          ],
        ),
        const SizedBox(height: 6),
        const Text(
          'Быстрая доставка, аккуратная упаковка. Курьер предупредил за час, всё пришло в срок.',
        ),
        const DemoCaption(
          'Spacer разводит имя и дату по краям, а звёзды собраны в компактный Row.',
        ),
      ],
    );
  }
}

class _Demo16 extends StatelessWidget {
  const _Demo16();

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _QuickAction(icon: Icons.call_outlined, label: 'Звонок'),
            _QuickAction(icon: Icons.chat_bubble_outline, label: 'Чат'),
            _QuickAction(icon: Icons.share_outlined, label: 'Отправить'),
            _QuickAction(icon: Icons.favorite_border, label: 'Избранное'),
          ],
        ),
        DemoCaption(
          'MainAxisAlignment.spaceEvenly оставляет одинаковые промежутки между кнопками и по краям.',
        ),
      ],
    );
  }
}

class _QuickAction extends StatelessWidget {
  const _QuickAction({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 64,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton.filledTonal(onPressed: () {}, icon: Icon(icon)),
          const SizedBox(height: 2),
          Text(
            label,
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}

class _Demo17 extends StatelessWidget {
  const _Demo17();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: scheme.surfaceContainerLow,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: scheme.outlineVariant),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                radius: 24,
                backgroundColor: scheme.primaryContainer,
                foregroundColor: scheme.onPrimaryContainer,
                child: const Text('ИК'),
              ),
              const SizedBox(height: 8),
              Text('Ирина Ковалёва', style: theme.textTheme.titleMedium),
              Text(
                'Product designer',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Проектирую интерфейсы для мобильных приложений и помогаю команде с дизайн-системой.',
              ),
              const SizedBox(height: 10),
              OutlinedButton(onPressed: () {}, child: const Text('Написать')),
            ],
          ),
        ),
        const DemoCaption(
          'CrossAxisAlignment.start прижимает аватар, имя, роль, описание и кнопку к левому краю.',
        ),
      ],
    );
  }
}

class _Demo18 extends StatelessWidget {
  const _Demo18();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    Widget step({
      required int number,
      required String label,
      required bool done,
      required bool active,
    }) {
      final Color background = done
          ? Colors.green
          : (active ? scheme.primary : scheme.surfaceContainerHighest);
      final Color foreground = done || active
          ? Colors.white
          : scheme.onSurfaceVariant;
      return SizedBox(
        width: 72,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 28,
              height: 28,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: background,
              ),
              child: done
                  ? const Icon(Icons.check, size: 16, color: Colors.white)
                  : Text(
                      '$number',
                      style: theme.textTheme.labelLarge?.copyWith(
                        color: foreground,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.bodySmall?.copyWith(
                color: active ? scheme.primary : scheme.onSurfaceVariant,
                fontWeight: active ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ],
        ),
      );
    }

    Widget line(Color color) {
      return Expanded(
        child: Container(
          height: 2,
          margin: const EdgeInsets.only(top: 13),
          color: color,
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            step(number: 1, label: 'Оформлен', done: true, active: false),
            line(Colors.green),
            step(number: 2, label: 'Сборка', done: false, active: true),
            line(scheme.outlineVariant),
            step(number: 3, label: 'Доставка', done: false, active: false),
          ],
        ),
        const DemoCaption(
          'Текущий этап — 2 из 3. Линии собраны из Expanded, а подписи стоят под кругами.',
        ),
      ],
    );
  }
}

class _Demo19 extends StatelessWidget {
  const _Demo19();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 6,
          crossAxisAlignment: WrapCrossAlignment.end,
          children: [
            Text(
              '2 490 ₽',
              style: theme.textTheme.bodySmall?.copyWith(
                color: scheme.onSurfaceVariant,
                decoration: TextDecoration.lineThrough,
              ),
            ),
            Text(
              '1 690 ₽',
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.red.shade600,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                '-32%',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
        const DemoCaption(
          'Wrap переносит элементы при нехватке места, а crossAxisAlignment.end выравнивает их по нижнему краю.',
        ),
      ],
    );
  }
}

class _Demo20 extends StatelessWidget {
  const _Demo20();

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Card(
          margin: EdgeInsets.zero,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: SizedBox(
              height: 56,
              child: Row(
                children: [
                  const Expanded(
                    child: _SpecCell(value: '48 000 км', label: 'Пробег'),
                  ),
                  VerticalDivider(
                    width: 12,
                    thickness: 1,
                    color: scheme.outlineVariant,
                  ),
                  const Expanded(
                    child: _SpecCell(value: '2021', label: 'Год'),
                  ),
                  VerticalDivider(
                    width: 12,
                    thickness: 1,
                    color: scheme.outlineVariant,
                  ),
                  const Expanded(
                    child: _SpecCell(value: '2.0 л', label: 'Мотор'),
                  ),
                ],
              ),
            ),
          ),
        ),
        const DemoCaption(
          'Три Expanded делят ширину поровну, а VerticalDivider отделяет характеристики без лишних отступов.',
        ),
      ],
    );
  }
}

class _SpecCell extends StatelessWidget {
  const _SpecCell({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          value,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: theme.textTheme.titleMedium,
        ),
        const SizedBox(height: 2),
        Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}
