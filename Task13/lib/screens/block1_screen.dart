import 'package:material_ui/material_ui.dart';

import '../widgets/lab_widgets.dart';

class Block1Screen extends StatelessWidget {
  const Block1Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Тема 1 · StatelessWidget')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          SectionCard(
            title: '1. Визитка специалиста',
            subtitle: 'Аватар с инициалами, бейдж роли и кнопка связи',
            child: _BusinessCard(),
          ),
          SectionCard(
            title: '2. Плитка характеристик товара',
            subtitle: 'Иконка, название характеристики и значение',
            child: _ProductSpecs(),
          ),
          SectionCard(
            title: '3. Рейтинг звездами',
            subtitle: 'Принимает double 4.5 и рисует 5 звезд',
            child: _StarRating(4.5),
          ),
          SectionCard(
            title: '4. Бейдж статуса заказа',
            subtitle: 'enum OrderStatus с зеленым, желтым и красным бейджем',
            child: _OrderStatusDemo(),
          ),
          SectionCard(
            title: '5. Прогресс с процентами',
            subtitle: 'LinearProgressIndicator с текстом внутри полосы',
            child: _ProgressDemo(),
          ),
          SectionCard(
            title: '6. Цитата с декоративной линией',
            subtitle: 'Цветная вертикальная полоса слева и курсив',
            child: _QuoteCard(),
          ),
          SectionCard(
            title: '7. Карточка баланса',
            subtitle: 'Градиент, маскированный номер и владелец',
            child: _BalanceCard(),
          ),
          SectionCard(
            title: '8. Элемент списка настроек',
            subtitle: 'Переиспользуемый LabSettingsTile со Switch',
            child: _SettingsDemo(),
          ),
          SectionCard(
            title: '9. Тег категории со счетчиком',
            subtitle: 'Овальный чип с названием и серым счетчиком',
            child: _CategoryTags(),
          ),
          SectionCard(
            title: '10. Empty state',
            subtitle: 'Иконка-иллюстрация, текст и кнопка сброса',
            child: _EmptyState(),
          ),
        ],
      ),
    );
  }
}

void _showMessage(BuildContext context, String message) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message)));
}

// 1. Визитка специалиста

class _BusinessCard extends StatelessWidget {
  const _BusinessCard();

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const CircleAvatar(
              radius: 28,
              child: Text(
                'АИ',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Анна Иванова',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 2),
                  const Text('Мобильный разработчик'),
                  const SizedBox(height: 6),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: colors.primaryContainer,
                      borderRadius: BorderRadius.circular(99),
                    ),
                    child: Text(
                      'Senior · Flutter',
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: colors.onPrimaryContainer,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Icon(
              Icons.email_outlined,
              size: 16,
              color: colors.onSurfaceVariant,
            ),
            const SizedBox(width: 6),
            const Expanded(child: Text('a.ivanova@example.ru')),
          ],
        ),
        const SizedBox(height: 10),
        SizedBox(
          width: double.infinity,
          child: FilledButton.tonalIcon(
            onPressed: () =>
                _showMessage(context, 'Сообщение отправлено Анне Ивановой'),
            icon: const Icon(Icons.chat_bubble_outline),
            label: const Text('Связаться'),
          ),
        ),
      ],
    );
  }
}

// 2. Плитка характеристик товара

class _ProductSpecs extends StatelessWidget {
  const _ProductSpecs();

  @override
  Widget build(BuildContext context) {
    const specs = [
      (Icons.memory, 'Процессор', 'Snapdragon 8 Gen 3'),
      (Icons.smartphone, 'Экран', '6.7" AMOLED · 120 Гц'),
      (Icons.photo_camera_outlined, 'Камера', '50 Мп'),
    ];

    return Column(
      children: [
        for (final spec in specs) ...[
          _SpecRow(spec.$1, spec.$2, spec.$3),
          if (spec != specs.last) const Divider(height: 16),
        ],
      ],
    );
  }
}

class _SpecRow extends StatelessWidget {
  const _SpecRow(this.icon, this.label, this.value);

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Row(
      children: [
        Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            color: colors.secondaryContainer,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, size: 18, color: colors.onSecondaryContainer),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(label, style: TextStyle(color: colors.onSurfaceVariant)),
        ),
        Text(
          value,
          style: const TextStyle(fontWeight: FontWeight.w600),
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }
}

// 3. Рейтинг звездами

class _StarRating extends StatelessWidget {
  const _StarRating(this.rating);

  final double rating;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Row(
      children: [
        for (var i = 0; i < 5; i++)
          Icon(_starFor(i), color: Colors.amber.shade600, size: 26),
        const SizedBox(width: 8),
        Text(
          '${rating.toStringAsFixed(1)} из 5',
          style: TextStyle(
            color: colors.onSurfaceVariant,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  IconData _starFor(int index) {
    final fill = rating - index;
    if (fill >= 1) return Icons.star_rounded;
    if (fill >= 0.5) return Icons.star_half_rounded;
    return Icons.star_outline_rounded;
  }
}

// 4. Бейдж статуса заказа

enum OrderStatus { created, processing, cancelled }

extension OrderStatusPresentation on OrderStatus {
  String get label => switch (this) {
    OrderStatus.created => 'Новый',
    OrderStatus.processing => 'В работе',
    OrderStatus.cancelled => 'Отменён',
  };
}

Color _orderStatusColor(OrderStatus status) => switch (status) {
  OrderStatus.created => Colors.green.shade600,
  OrderStatus.processing => Colors.amber.shade800,
  OrderStatus.cancelled => Colors.red.shade600,
};

class _OrderStatusDemo extends StatelessWidget {
  const _OrderStatusDemo();

  @override
  Widget build(BuildContext context) {
    const orders = [
      (OrderStatus.created, '№ 2026-041'),
      (OrderStatus.processing, '№ 2026-037'),
      (OrderStatus.cancelled, '№ 2026-029'),
    ];
    final colors = Theme.of(context).colorScheme;

    return Column(
      children: [
        for (final order in orders)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Row(
              children: [
                Icon(
                  Icons.receipt_long_outlined,
                  size: 18,
                  color: colors.onSurfaceVariant,
                ),
                const SizedBox(width: 8),
                Expanded(child: Text('Заказ ${order.$2}')),
                _OrderStatusBadge(order.$1),
              ],
            ),
          ),
      ],
    );
  }
}

class _OrderStatusBadge extends StatelessWidget {
  const _OrderStatusBadge(this.status);

  final OrderStatus status;

  @override
  Widget build(BuildContext context) {
    final color = _orderStatusColor(status);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(99),
        border: Border.all(color: color.withValues(alpha: 0.4)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(width: 6),
          Text(
            status.label,
            style: TextStyle(
              color: color,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

// 5. Прогресс с процентами

class _ProgressDemo extends StatelessWidget {
  const _ProgressDemo();

  @override
  Widget build(BuildContext context) {
    const progress = 0.72;
    final colors = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(99),
          child: SizedBox(
            width: double.infinity,
            height: 24,
            child: Stack(
              fit: StackFit.expand,
              children: [
                LinearProgressIndicator(
                  value: progress,
                  color: colors.primary,
                  backgroundColor: colors.surfaceContainerHighest,
                ),
                Center(
                  child: Text(
                    '${(progress * 100).round()}%',
                    style: TextStyle(
                      color: colors.onPrimary,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Заполнено 18 из 25 шагов',
          style: Theme.of(context).textTheme.bodySmall
              ?.copyWith(color: colors.onSurfaceVariant),
        ),
      ],
    );
  }
}

// 6. Цитата с декоративной линией

class _QuoteCard extends StatelessWidget {
  const _QuoteCard();

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            width: 4,
            decoration: BoxDecoration(
              color: colors.primary,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '«Простота — это высшая степень изысканности»',
                  style: Theme.of(context).textTheme.bodyLarge
                      ?.copyWith(fontStyle: FontStyle.italic, height: 1.35),
                ),
                const SizedBox(height: 6),
                Text(
                  '— Леонардо да Винчи',
                  style: Theme.of(context).textTheme.bodySmall
                      ?.copyWith(color: colors.onSurfaceVariant),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// 7. Карточка баланса

class _BalanceCard extends StatelessWidget {
  const _BalanceCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF1D4ED8), Color(0xFF7C3AED)],
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF1D4ED8).withValues(alpha: 0.3),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Text(
                'Баланс',
                style: TextStyle(color: Colors.white70, fontSize: 13),
              ),
              Spacer(),
              Icon(Icons.contactless_rounded, color: Colors.white70, size: 22),
            ],
          ),
          const SizedBox(height: 6),
          const Text(
            '128 400 ₽',
            style: TextStyle(
              color: Colors.white,
              fontSize: 26,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 18),
          const FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              '••••  ••••  ••••  4281',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                letterSpacing: 2.2,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              const Expanded(
                child: Text(
                  'ANNA IVANOVA',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 12,
                    letterSpacing: 1.2,
                  ),
                ),
              ),
              Text(
                '09/28',
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.8),
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// 8. Элемент списка настроек

class LabSettingsTile extends StatelessWidget {
  const LabSettingsTile({
    super.key,
    required this.icon,
    required this.title,
    this.subtitle,
    required this.value,
    required this.onChanged,
  });

  final IconData icon;
  final String title;
  final String? subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Container(
        width: 38,
        height: 38,
        decoration: BoxDecoration(
          color: colors.secondaryContainer,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, size: 20, color: colors.onSecondaryContainer),
      ),
      title: Text(title),
      subtitle: subtitle == null ? null : Text(subtitle!),
      trailing: Switch(value: value, onChanged: onChanged),
    );
  }
}

class _SettingsDemo extends StatefulWidget {
  const _SettingsDemo();

  @override
  State<_SettingsDemo> createState() => _SettingsDemoState();
}

class _SettingsDemoState extends State<_SettingsDemo> {
  bool _notifications = true;
  bool _sound = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        LabSettingsTile(
          icon: Icons.notifications_active_outlined,
          title: 'Push-уведомления',
          subtitle: 'Новости и статусы заказов',
          value: _notifications,
          onChanged: (value) => setState(() => _notifications = value),
        ),
        const Divider(height: 1),
        LabSettingsTile(
          icon: Icons.volume_up_outlined,
          title: 'Звук',
          subtitle: 'Сигнал при новом сообщении',
          value: _sound,
          onChanged: (value) => setState(() => _sound = value),
        ),
      ],
    );
  }
}

// 9. Тег категории со счетчиком

class _CategoryTags extends StatelessWidget {
  const _CategoryTags();

  @override
  Widget build(BuildContext context) {
    return const Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        _CategoryChip(label: 'Дизайн', count: 12),
        _CategoryChip(label: 'Код', count: 34),
        _CategoryChip(label: 'Тексты', count: 7),
      ],
    );
  }
}

class _CategoryChip extends StatelessWidget {
  const _CategoryChip({required this.label, required this.count});

  final String label;
  final int count;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Material(
      color: colors.surfaceContainerLow,
      shape: StadiumBorder(side: BorderSide(color: colors.outlineVariant)),
      child: InkWell(
        customBorder: const StadiumBorder(),
        onTap: () =>
            _showMessage(context, 'Категория «$label»: $count материалов'),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(14, 7, 7, 7),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(label, style: const TextStyle(fontWeight: FontWeight.w500)),
              const SizedBox(width: 8),
              Container(
                width: 24,
                height: 24,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: colors.surfaceContainerHighest,
                  shape: BoxShape.circle,
                ),
                child: Text(
                  '$count',
                  style: TextStyle(
                    color: colors.onSurfaceVariant,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// 10. Empty state

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return SizedBox(
      width: double.infinity,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Column(
          children: [
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                color: colors.primaryContainer.withValues(alpha: 0.6),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.search_off_rounded,
                size: 36,
                color: colors.onPrimaryContainer,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'Ничего не найдено',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 4),
            Text(
              'Попробуйте изменить запрос или сбросить фильтры',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodySmall
                  ?.copyWith(color: colors.onSurfaceVariant),
            ),
            const SizedBox(height: 14),
            FilledButton.tonalIcon(
              onPressed: () => _showMessage(context, 'Фильтры сброшены'),
              icon: const Icon(Icons.restart_alt),
              label: const Text('Сбросить фильтры'),
            ),
          ],
        ),
      ),
    );
  }
}
