import 'package:material_ui/material_ui.dart';

import '../widgets/lab_widgets.dart';

class Block4Screen extends StatelessWidget {
  const Block4Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Тема 4 · Keys')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          SectionCard(
            title: '31. To-Do с перестановкой',
            subtitle: 'ReorderableListView и ValueKey для элементов списка',
            child: _ReorderableTodoDemo(),
          ),
          SectionCard(
            title: '32. Dismissible',
            subtitle: 'Удаление свайпом и восстановление через SnackBar',
            child: _DismissibleDemo(),
          ),
          SectionCard(
            title: '33. GlobalKey<FormState>',
            subtitle: 'Пять полей и одна кнопка полного сброса',
            child: _FormResetDemo(),
          ),
          SectionCard(
            title: '34. PageStorageKey',
            subtitle: 'Сохранение позиции прокрутки на двух вкладках',
            child: _PageStorageDemo(),
          ),
          SectionCard(
            title: '35. AnimatedSwitcher',
            subtitle: 'Смена иконок с разными ключами и анимацией',
            child: _AnimatedSwitcherDemo(),
          ),
          SectionCard(
            title: '36. ObjectKey',
            subtitle: 'Ключи, привязанные к объектам Product',
            child: _ObjectKeyDemo(),
          ),
          SectionCard(
            title: '37. UniqueKey',
            subtitle: 'Сброс состояния калькулятора заменой ключа',
            child: _UniqueKeyDemo(),
          ),
          SectionCard(
            title: '38. GlobalKey и размер',
            subtitle: 'Чтение size через currentContext',
            child: _MeasureDemo(),
          ),
          SectionCard(
            title: '39. Дубликат GlobalKey',
            subtitle:
                'Документация: почему один ключ нельзя использовать дважды',
            child: _DuplicateKeyDoc(),
          ),
          SectionCard(
            title: '40. Перенос виджета между родителями',
            subtitle: 'GlobalKey сохраняет состояние при смене раскладки',
            child: _MoveGlobalKeyDemo(),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// 31. ReorderableListView + ValueKey
// ---------------------------------------------------------------------------

class _TodoEntry {
  const _TodoEntry(this.id, this.title);

  final int id;
  final String title;
}

class _ReorderableTodoDemo extends StatefulWidget {
  const _ReorderableTodoDemo();

  @override
  State<_ReorderableTodoDemo> createState() => _ReorderableTodoDemoState();
}

class _ReorderableTodoDemoState extends State<_ReorderableTodoDemo> {
  int _nextId = 5;
  final List<_TodoEntry> _items = [
    const _TodoEntry(1, 'Купить молоко'),
    const _TodoEntry(2, 'Позвонить в банк'),
    const _TodoEntry(3, 'Сдать отчёт'),
    const _TodoEntry(4, 'Полить цветы'),
  ];

  void _onReorder(int oldIndex, int newIndex) {
    setState(() {
      final item = _items.removeAt(oldIndex);
      _items.insert(newIndex, item);
    });
  }

  void _add() {
    setState(() {
      final number = _items.length + 1;
      _items.add(_TodoEntry(_nextId++, 'Новая задача $number'));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ReorderableListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          buildDefaultDragHandles: false,
          itemCount: _items.length,
          onReorderItem: _onReorder,
          itemBuilder: (context, index) {
            final item = _items[index];
            return Card(
              key: ValueKey<int>(item.id),
              margin: const EdgeInsets.only(bottom: 6),
              child: ListTile(
                dense: true,
                leading: CircleAvatar(radius: 12, child: Text('${index + 1}')),
                title: Text(item.title),
                trailing: ReorderableDragStartListener(
                  index: index,
                  child: const Padding(
                    padding: EdgeInsets.all(4),
                    child: Icon(Icons.drag_indicator),
                  ),
                ),
              ),
            );
          },
        ),
        TextButton.icon(
          onPressed: _add,
          icon: const Icon(Icons.add),
          label: const Text('Добавить задачу'),
        ),
        Text(
          'Карточки перетаскиваются за ручку справа. Ключ ValueKey(id) '
          'позволяет списку отличать элементы при перестановке.',
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// 32. Dismissible + SnackBar restore
// ---------------------------------------------------------------------------

class _SwipeItem {
  const _SwipeItem(this.id, this.title);

  final int id;
  final String title;
}

class _DismissibleDemo extends StatefulWidget {
  const _DismissibleDemo();

  @override
  State<_DismissibleDemo> createState() => _DismissibleDemoState();
}

class _DismissibleDemoState extends State<_DismissibleDemo> {
  static const List<_SwipeItem> _initialItems = [
    _SwipeItem(1, 'Сообщение от Анны'),
    _SwipeItem(2, 'Напоминание о встрече'),
    _SwipeItem(3, 'Счёт за интернет'),
    _SwipeItem(4, 'Новая рассылка'),
  ];

  late List<_SwipeItem> _items = List.of(_initialItems);

  void _dismiss(_SwipeItem item) {
    final index = _items.indexOf(item);
    if (index < 0) {
      return;
    }

    setState(() => _items.removeAt(index));

    final messenger = ScaffoldMessenger.of(context);
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('Удалено: ${item.title}'),
          action: SnackBarAction(
            label: 'Восстановить',
            onPressed: () {
              if (!mounted) {
                return;
              }
              setState(() {
                final position = index > _items.length ? _items.length : index;
                _items.insert(position, item);
              });
            },
          ),
        ),
      );
  }

  void _restoreAll() {
    setState(() => _items = List.of(_initialItems));
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final item in _items)
          Dismissible(
            key: ValueKey<int>(item.id),
            direction: DismissDirection.endToStart,
            background: Container(
              margin: const EdgeInsets.only(bottom: 6),
              padding: const EdgeInsets.symmetric(horizontal: 20),
              alignment: Alignment.centerRight,
              decoration: BoxDecoration(
                color: Colors.red,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.delete, color: Colors.white),
            ),
            onDismissed: (_) => _dismiss(item),
            child: Card(
              margin: const EdgeInsets.only(bottom: 6),
              child: ListTile(
                dense: true,
                leading: const Icon(Icons.mail_outline),
                title: Text(item.title),
                subtitle: const Text('Смахните влево, чтобы удалить'),
              ),
            ),
          ),
        if (_items.isEmpty)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 12),
            child: Text(
              'Список пуст. Верните элементы из SnackBar или кнопкой ниже.',
            ),
          ),
        TextButton.icon(
          onPressed: _restoreAll,
          icon: const Icon(Icons.restore),
          label: const Text('Вернуть все'),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// 33. GlobalKey<FormState>
// ---------------------------------------------------------------------------

class _FormResetDemo extends StatefulWidget {
  const _FormResetDemo();

  @override
  State<_FormResetDemo> createState() => _FormResetDemoState();
}

class _FormResetDemoState extends State<_FormResetDemo> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  void _reset() {
    _formKey.currentState?.reset();
    FocusScope.of(context).unfocus();
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(const SnackBar(content: Text('Все 5 полей сброшены')));
  }

  Widget _field({
    required String label,
    String? hint,
    TextInputType? keyboardType,
    int maxLines = 1,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: TextFormField(
        keyboardType: keyboardType,
        maxLines: maxLines,
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          isDense: true,
          border: const OutlineInputBorder(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Form(
          key: _formKey,
          child: Column(
            children: [
              _field(label: 'Имя и фамилия', hint: 'Иван Петров'),
              _field(
                label: 'Email',
                hint: 'ivan@example.com',
                keyboardType: TextInputType.emailAddress,
              ),
              _field(
                label: 'Телефон',
                hint: '+7 900 000-00-00',
                keyboardType: TextInputType.phone,
              ),
              _field(label: 'Город', hint: 'Москва'),
              _field(
                label: 'Комментарий',
                hint: 'Пара строк текста',
                maxLines: 2,
              ),
            ],
          ),
        ),
        const SizedBox(height: 2),
        FilledButton.tonalIcon(
          onPressed: _reset,
          icon: const Icon(Icons.restart_alt),
          label: const Text('Сбросить все поля'),
        ),
        const SizedBox(height: 8),
        Text(
          'Кнопка вызывает reset() через GlobalKey<FormState> — '
          'очищаются все пять полей и снимается фокус.',
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// 34. PageStorageKey + tabs
// ---------------------------------------------------------------------------

class _PageStorageDemo extends StatelessWidget {
  const _PageStorageDemo();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 300,
      child: DefaultTabController(
        length: 2,
        child: Column(
          children: [
            const TabBar(
              tabs: [
                Tab(text: 'Вкладка A'),
                Tab(text: 'Вкладка B'),
              ],
            ),
            Expanded(
              child: TabBarView(
                children: [
                  _StorageList(
                    storageKey: 'block4_tab_a',
                    color: Colors.indigo,
                    title: 'A',
                  ),
                  _StorageList(
                    storageKey: 'block4_tab_b',
                    color: Colors.teal,
                    title: 'B',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StorageList extends StatelessWidget {
  const _StorageList({
    required this.storageKey,
    required this.color,
    required this.title,
  });

  final String storageKey;
  final Color color;
  final String title;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      key: PageStorageKey<String>(storageKey),
      padding: const EdgeInsets.symmetric(vertical: 8),
      itemCount: 40,
      itemBuilder: (context, index) {
        return ListTile(
          dense: true,
          leading: CircleAvatar(
            radius: 12,
            backgroundColor: color.withValues(alpha: 0.15),
            child: Text(
              '${index + 1}',
              style: TextStyle(color: color, fontSize: 11),
            ),
          ),
          title: Text('Вкладка $title · элемент ${index + 1}'),
        );
      },
    );
  }
}

// ---------------------------------------------------------------------------
// 35. AnimatedSwitcher
// ---------------------------------------------------------------------------

class _AnimatedSwitcherDemo extends StatefulWidget {
  const _AnimatedSwitcherDemo();

  @override
  State<_AnimatedSwitcherDemo> createState() => _AnimatedSwitcherDemoState();
}

class _AnimatedSwitcherDemoState extends State<_AnimatedSwitcherDemo> {
  bool _isDark = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Center(
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 350),
            switchInCurve: Curves.easeOutCubic,
            switchOutCurve: Curves.easeIn,
            transitionBuilder: (child, animation) {
              return FadeTransition(
                opacity: animation,
                child: ScaleTransition(scale: animation, child: child),
              );
            },
            child: _isDark
                ? const Icon(
                    Icons.dark_mode,
                    key: ValueKey<String>('dark'),
                    size: 64,
                    color: Colors.indigo,
                  )
                : const Icon(
                    Icons.light_mode,
                    key: ValueKey<String>('light'),
                    size: 64,
                    color: Colors.orange,
                  ),
          ),
        ),
        const SizedBox(height: 4),
        Center(
          child: Text(
            _isDark ? 'Тёмная тема' : 'Светлая тема',
            style: Theme.of(context).textTheme.titleSmall,
          ),
        ),
        Center(
          child: FilledButton.tonalIcon(
            onPressed: () => setState(() => _isDark = !_isDark),
            icon: const Icon(Icons.swap_horiz),
            label: const Text('Переключить иконку'),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'У иконок разные ValueKey. AnimatedSwitcher замечает новый ключ '
          'и проигрывает масштабирование вместе с затуханием.',
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// 36. ObjectKey
// ---------------------------------------------------------------------------

class _Product {
  const _Product(this.name, this.price);

  final String name;
  final double price;

  @override
  String toString() => '$name (${price.toStringAsFixed(0)} ₽)';
}

class _ObjectKeyDemo extends StatefulWidget {
  const _ObjectKeyDemo();

  @override
  State<_ObjectKeyDemo> createState() => _ObjectKeyDemoState();
}

class _ObjectKeyDemoState extends State<_ObjectKeyDemo> {
  static const List<_Product> _initialProducts = [
    _Product('Кофе', 320.0),
    _Product('Круассан', 180.0),
    _Product('Сок', 140.0),
    _Product('Шоколад', 210.0),
  ];

  late List<_Product> _products = List.of(_initialProducts);
  int _next = 1;

  void _add() {
    setState(() {
      final number = _next++;
      _products.add(_Product('Товар $number', 100.0 + number * 25));
    });
  }

  void _remove(_Product product) {
    setState(() => _products.remove(product));
  }

  void _reset() {
    setState(() => _products = List.of(_initialProducts));
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        InfoRow('Товаров в списке', '${_products.length}'),
        const SizedBox(height: 6),
        for (final product in _products)
          Padding(
            key: ObjectKey(product),
            padding: const EdgeInsets.only(bottom: 6),
            child: Card(
              margin: EdgeInsets.zero,
              child: ListTile(
                dense: true,
                leading: const Icon(Icons.shopping_bag_outlined),
                title: Text(product.name),
                subtitle: Text(
                  '${product.price.toStringAsFixed(0)} ₽ · '
                  'ObjectKey → ${identityHashCode(product)}',
                ),
                trailing: IconButton(
                  tooltip: 'Удалить',
                  icon: const Icon(Icons.close),
                  onPressed: () => _remove(product),
                ),
              ),
            ),
          ),
        if (_products.isEmpty)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 8),
            child: Text('Все товары удалены.'),
          ),
        const SizedBox(height: 4),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            TextButton.icon(
              onPressed: _add,
              icon: const Icon(Icons.add),
              label: const Text('Добавить товар'),
            ),
            TextButton.icon(
              onPressed: _reset,
              icon: const Icon(Icons.restore),
              label: const Text('Сбросить список'),
            ),
          ],
        ),
        Text(
          'ObjectKey(product) сравнивает объекты по идентичности. '
          'У каждого экземпляра Product свой ключ и своё состояние строки.',
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// 37. UniqueKey reset
// ---------------------------------------------------------------------------

class _UniqueKeyDemo extends StatelessWidget {
  const _UniqueKeyDemo();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Внутри диалога живёт StatefulWidget-калькулятор. '
          'Кнопка «Сбросить» заменяет его ключ на новый UniqueKey — '
          'Flutter уничтожает старое состояние и создаёт новое с нулём.',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(height: 8),
        FilledButton.icon(
          onPressed: () {
            showDialog<void>(
              context: context,
              builder: (_) => const _CalculatorDialog(),
            );
          },
          icon: const Icon(Icons.calculate),
          label: const Text('Открыть калькулятор'),
        ),
      ],
    );
  }
}

class _CalculatorDialog extends StatefulWidget {
  const _CalculatorDialog();

  @override
  State<_CalculatorDialog> createState() => _CalculatorDialogState();
}

class _CalculatorDialogState extends State<_CalculatorDialog> {
  Key _calculatorKey = UniqueKey();

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Калькулятор'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _Calculator(key: _calculatorKey),
          const SizedBox(height: 10),
          Text(
            'Текущий ключ: UniqueKey → '
            '${identityHashCode(_calculatorKey)}',
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => setState(() => _calculatorKey = UniqueKey()),
          child: const Text('Сбросить'),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Закрыть'),
        ),
      ],
    );
  }
}

class _Calculator extends StatefulWidget {
  const _Calculator({super.key});

  @override
  State<_Calculator> createState() => _CalculatorState();
}

class _CalculatorState extends State<_Calculator> {
  int _value = 0;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          alignment: Alignment.centerRight,
          decoration: BoxDecoration(
            color: scheme.primaryContainer,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            '$_value',
            style: Theme.of(context).textTheme.headlineMedium
                ?.copyWith(color: scheme.onPrimaryContainer),
          ),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            OutlinedButton(
              onPressed: () => setState(() => _value += 1),
              child: const Text('+1'),
            ),
            OutlinedButton(
              onPressed: () => setState(() => _value *= 2),
              child: const Text('×2'),
            ),
            OutlinedButton(
              onPressed: () => setState(() => _value -= 1),
              child: const Text('−1'),
            ),
          ],
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// 38. GlobalKey size
// ---------------------------------------------------------------------------

class _MeasureDemo extends StatefulWidget {
  const _MeasureDemo();

  @override
  State<_MeasureDemo> createState() => _MeasureDemoState();
}

class _MeasureDemoState extends State<_MeasureDemo> {
  final GlobalKey _targetKey = GlobalKey();
  Size? _size;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _measure());
  }

  void _measure() {
    if (!mounted) {
      return;
    }
    setState(() => _size = _targetKey.currentContext?.size);
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          key: _targetKey,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: scheme.primaryContainer,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Измеряемый блок',
                style: TextStyle(
                  color: scheme.onPrimaryContainer,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Размер читается через GlobalKey.currentContext?.size.',
                style: TextStyle(
                  color: scheme.onPrimaryContainer,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        InfoRow(
          'Ширина',
          _size == null ? '—' : '${_size!.width.toStringAsFixed(1)} px',
        ),
        InfoRow(
          'Высота',
          _size == null ? '—' : '${_size!.height.toStringAsFixed(1)} px',
        ),
        const SizedBox(height: 8),
        FilledButton.tonalIcon(
          onPressed: _measure,
          icon: const Icon(Icons.straighten),
          label: const Text('Измерить'),
        ),
        const SizedBox(height: 8),
        Text(
          'Первый замер выполняется после первой отрисовки, '
          'кнопка «Измерить» повторяет чтение.',
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// 39. Duplicate GlobalKey — documentation only
// ---------------------------------------------------------------------------

class _DuplicateKeyDoc extends StatelessWidget {
  const _DuplicateKeyDoc();

  static const String _badCode = '''// ПЛОХО: один GlobalKey — два виджета
final key = GlobalKey();

Column(
  children: [
    Container(key: key, child: const Text('A')),
    Container(key: key, child: const Text('B')), // ошибка
  ],
)''';

  static const String _goodCode = '''// ХОРОШО: у каждого виджета свой ключ
final keyA = GlobalKey();
final keyB = GlobalKey();

// Для элементов списка используйте ValueKey/ObjectKey,
// а GlobalKey оставляйте для доступа к состоянию.''';

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final codeStyle = Theme.of(context).textTheme.bodySmall?.copyWith(
      fontFamily: 'monospace',
      fontFamilyFallback: const ['Courier New', 'Consolas'],
      height: 1.45,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Один и тот же GlobalKey нельзя одновременно назначить двум виджетам. '
          'Flutter обнаруживает это при сборке и выбрасывает ошибку '
          '«Duplicate GlobalKey detected in widget tree» / '
          '«Multiple widgets used the same GlobalKey» — приложение падает.',
        ),
        const SizedBox(height: 12),
        _CodeBlock(
          title: 'Плохо',
          code: _badCode,
          color: scheme.errorContainer,
          textStyle: codeStyle,
        ),
        const SizedBox(height: 8),
        _CodeBlock(
          title: 'Хорошо',
          code: _goodCode,
          color: scheme.primaryContainer,
          textStyle: codeStyle,
        ),
        const SizedBox(height: 8),
        Text(
          'Краш здесь не демонстрируется: карточка содержит только объяснение '
          'и примеры кода.',
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }
}

class _CodeBlock extends StatelessWidget {
  const _CodeBlock({
    required this.title,
    required this.code,
    required this.color,
    this.textStyle,
  });

  final String title;
  final String code;
  final Color color;
  final TextStyle? textStyle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: Theme.of(context).textTheme.titleSmall),
        const SizedBox(height: 4),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(8),
          ),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Text(code, style: textStyle),
          ),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// 40. Moving a widget with GlobalKey
// ---------------------------------------------------------------------------

class _MoveGlobalKeyDemo extends StatefulWidget {
  const _MoveGlobalKeyDemo();

  @override
  State<_MoveGlobalKeyDemo> createState() => _MoveGlobalKeyDemoState();
}

class _MoveGlobalKeyDemoState extends State<_MoveGlobalKeyDemo> {
  final GlobalKey<_PlayerState> _playerKey = GlobalKey<_PlayerState>();
  bool _fullscreen = false;

  Widget _buildPlayer() => _Player(key: _playerKey);

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final background = BoxDecoration(
      color: scheme.surfaceContainerHighest,
      borderRadius: BorderRadius.circular(12),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                _fullscreen
                    ? 'Режим: на весь экран (Expanded)'
                    : 'Режим: плавающий (Positioned)',
                style: Theme.of(context).textTheme.titleSmall,
              ),
            ),
            FilledButton.tonalIcon(
              onPressed: () => setState(() => _fullscreen = !_fullscreen),
              icon: Icon(
                _fullscreen ? Icons.picture_in_picture_alt : Icons.fullscreen,
              ),
              label: Text(_fullscreen ? 'Свернуть' : 'Развернуть'),
            ),
          ],
        ),
        const SizedBox(height: 8),
        SizedBox(
          height: 280,
          child: Column(
            children: [
              Expanded(
                child: _fullscreen
                    ? Container(
                        padding: const EdgeInsets.all(12),
                        decoration: background,
                        child: _buildPlayer(),
                      )
                    : Stack(
                        children: [
                          Positioned.fill(
                            child: Container(
                              alignment: Alignment.center,
                              decoration: background,
                              child: Text(
                                'Основная область',
                                style: TextStyle(
                                  color: scheme.onSurfaceVariant,
                                ),
                              ),
                            ),
                          ),
                          Positioned(
                            right: 12,
                            bottom: 12,
                            width: 170,
                            height: 110,
                            child: _buildPlayer(),
                          ),
                        ],
                      ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Счётчик и play/pause остаются прежними при переносе: '
          'GlobalKey<_PlayerState> переносит State между Expanded и Positioned.',
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }
}

class _Player extends StatefulWidget {
  const _Player({super.key});

  @override
  State<_Player> createState() => _PlayerState();
}

class _PlayerState extends State<_Player> {
  int _counter = 0;
  bool _playing = false;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Material(
      elevation: 4,
      color: scheme.primaryContainer,
      borderRadius: BorderRadius.circular(12),
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  tooltip: _playing ? 'Пауза' : 'Играть',
                  visualDensity: VisualDensity.compact,
                  onPressed: () => setState(() => _playing = !_playing),
                  icon: Icon(
                    _playing ? Icons.pause_circle : Icons.play_circle,
                    color: scheme.onPrimaryContainer,
                  ),
                ),
                Text(
                  '$_counter',
                  style: Theme.of(context).textTheme.titleLarge
                      ?.copyWith(color: scheme.onPrimaryContainer),
                ),
                IconButton(
                  tooltip: 'Увеличить счётчик',
                  visualDensity: VisualDensity.compact,
                  onPressed: () => setState(() => _counter += 1),
                  icon: Icon(Icons.add, color: scheme.onPrimaryContainer),
                ),
              ],
            ),
            Text(
              _playing ? 'Играет' : 'Пауза',
              style: TextStyle(fontSize: 11, color: scheme.onPrimaryContainer),
            ),
          ],
        ),
      ),
    );
  }
}
