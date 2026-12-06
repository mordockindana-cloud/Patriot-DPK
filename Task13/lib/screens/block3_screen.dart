import 'package:material_ui/material_ui.dart';

import '../widgets/lab_widgets.dart';

class Block3Screen extends StatelessWidget {
  const Block3Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Тема 3 · BuildContext')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          SectionCard(
            title: '21. Адаптивный размер шрифта',
            subtitle: 'fontSize = 5% от MediaQuery.sizeOf(context).width',
            child: _ResponsiveFontDemo(),
          ),
          SectionCard(
            title: '22. Диалог подтверждения',
            subtitle: 'showDialog<bool> с результатом в тексте и SnackBar',
            child: _ConfirmDialogDemo(),
          ),
          SectionCard(
            title: '23. SnackBar с отменой',
            subtitle: 'SnackBarAction «Отменить» показывает подтверждение',
            child: _SnackBarUndoDemo(),
          ),
          SectionCard(
            title: '24. Проверка тёмной темы',
            subtitle: 'Theme.of(context).brightness и локальное тёмное переопределение',
            child: _DarkThemeDemo(),
          ),
          SectionCard(
            title: '25. Поиск Form в глубине дерева',
            subtitle: 'Дочерний виджет вызывает Form.maybeOf(context)?.reset()',
            child: _DeepFormSearchDemo(),
          ),
          SectionCard(
            title: '26. Вырез и статус-бар',
            subtitle: 'MediaQuery.paddingOf и MediaQuery.viewPaddingOf',
            child: _SystemInsetsDemo(),
          ),
          SectionCard(
            title: '27. Скрытие клавиатуры',
            subtitle:
                'FocusScope.of(context).unfocus() по нажатию на пустую область',
            child: _UnfocusDemo(),
          ),
          SectionCard(
            title: '28. Аргументы маршрута',
            subtitle: 'RouteSettings(arguments: ...) и ModalRoute.of(context)',
            child: _RouteArgumentsDemo(),
          ),
          SectionCard(
            title: '29. Диалог выбора цвета',
            subtitle: 'showDialog<Color> возвращает выбранный цвет',
            child: _ColorPickerDemo(),
          ),
          SectionCard(
            title: '30. Изоляция локальной темы',
            subtitle: 'Theme.copyWith действует только внутри обёрнутого Card',
            child: _LocalThemeDemo(),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// 21. Адаптивный размер шрифта
// ---------------------------------------------------------------------------

class _ResponsiveFontDemo extends StatelessWidget {
  const _ResponsiveFontDemo();

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final fontSize = width * 0.05;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Адаптивный заголовок',
          style: TextStyle(fontSize: fontSize, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 12),
        InfoRow('Ширина экрана', '${width.toStringAsFixed(1)} px'),
        InfoRow('Размер шрифта (5%)', '${fontSize.toStringAsFixed(2)} px'),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// 22. Диалог подтверждения
// ---------------------------------------------------------------------------

Future<bool?> showConfirmDialog(BuildContext context) {
  return showDialog<bool>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: const Text('Подтверждение'),
      content: const Text('Вы действительно хотите выполнить это действие?'),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(dialogContext).pop(false),
          child: const Text('Отмена'),
        ),
        FilledButton(
          onPressed: () => Navigator.of(dialogContext).pop(true),
          child: const Text('Подтвердить'),
        ),
      ],
    ),
  );
}

class _ConfirmDialogDemo extends StatefulWidget {
  const _ConfirmDialogDemo();

  @override
  State<_ConfirmDialogDemo> createState() => _ConfirmDialogDemoState();
}

class _ConfirmDialogDemoState extends State<_ConfirmDialogDemo> {
  String _result = 'Диалог ещё не открывался';

  Future<void> _ask() async {
    final confirmed = await showConfirmDialog(context);
    if (!mounted) {
      return;
    }
    setState(() {
      _result = confirmed == null
          ? 'Диалог закрыт без выбора'
          : confirmed
          ? 'Пользователь подтвердил действие'
          : 'Пользователь отменил действие';
    });
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(_result)));
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FilledButton.icon(
          onPressed: _ask,
          icon: const Icon(Icons.help_outline),
          label: const Text('Запросить подтверждение'),
        ),
        const SizedBox(height: 12),
        Text('Результат: $_result'),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// 23. SnackBar с Undo
// ---------------------------------------------------------------------------

class _SnackBarUndoDemo extends StatefulWidget {
  const _SnackBarUndoDemo();

  @override
  State<_SnackBarUndoDemo> createState() => _SnackBarUndoDemoState();
}

class _SnackBarUndoDemoState extends State<_SnackBarUndoDemo> {
  String _status = 'Отмена ещё не выполнялась';

  void _showSnackBar() {
    final messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(
      SnackBar(
        content: const Text('Элемент удалён'),
        action: SnackBarAction(
          label: 'Отменить',
          onPressed: () {
            if (mounted) {
              setState(
                () => _status = 'Удаление отменено — элемент восстановлен',
              );
            }
            messenger.showSnackBar(
              const SnackBar(content: Text('Действие отменено')),
            );
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        OutlinedButton.icon(
          onPressed: _showSnackBar,
          icon: const Icon(Icons.delete_outline),
          label: const Text('Удалить элемент'),
        ),
        const SizedBox(height: 12),
        Text('Статус: $_status'),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// 24. Проверка тёмной темы
// ---------------------------------------------------------------------------

class _DarkThemeDemo extends StatelessWidget {
  const _DarkThemeDemo();

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        InfoRow(
          'Текущая яркость',
          isDark ? 'Brightness.dark' : 'Brightness.light',
        ),
        Text(
          isDark
              ? 'Фон приложения тёмный — используем светлый текст.'
              : 'Фон приложения светлый — используем тёмный текст.',
        ),
        const SizedBox(height: 12),
        Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.fromSeed(
              seedColor: Colors.teal,
              brightness: Brightness.dark,
            ),
          ),
          child: Builder(
            builder: (context) {
              final scheme = Theme.of(context).colorScheme;
              final innerIsDark =
                  Theme.of(context).brightness == Brightness.dark;
              return Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: scheme.surface,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  innerIsDark
                      ? 'Внутри локальной Theme: Brightness.dark — текст светлый.'
                      : 'Внутри локальной Theme: Brightness.light — текст тёмный.',
                  style: TextStyle(color: scheme.onSurface),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// 25. Поиск Form в глубине дерева
// ---------------------------------------------------------------------------

class _DeepFormSearchDemo extends StatefulWidget {
  const _DeepFormSearchDemo();

  @override
  State<_DeepFormSearchDemo> createState() => _DeepFormSearchDemoState();
}

class _DeepFormSearchDemoState extends State<_DeepFormSearchDemo> {
  final _formKey = GlobalKey<FormState>();
  int _resetCount = 0;

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextFormField(
            initialValue: 'Иван Петров',
            decoration: const InputDecoration(
              labelText: 'Имя',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          TextFormField(
            initialValue: 'ivan@example.com',
            decoration: const InputDecoration(
              labelText: 'E-mail',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          _FormResetButton(onReset: () => setState(() => _resetCount++)),
          const SizedBox(height: 8),
          Text('Сбросов выполнено: $_resetCount'),
        ],
      ),
    );
  }
}

class _FormResetButton extends StatelessWidget {
  const _FormResetButton({required this.onReset});

  final VoidCallback onReset;

  @override
  Widget build(BuildContext context) {
    final form = Form.maybeOf(context);
    return OutlinedButton.icon(
      onPressed: form == null
          ? null
          : () {
              Form.maybeOf(context)?.reset();
              onReset();
            },
      icon: const Icon(Icons.restart_alt),
      label: Text(
        form == null ? 'Form не найден' : 'Сбросить форму из дочернего виджета',
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// 26. Вырез и статус-бар
// ---------------------------------------------------------------------------

class _SystemInsetsDemo extends StatelessWidget {
  const _SystemInsetsDemo();

  @override
  Widget build(BuildContext context) {
    final padding = MediaQuery.paddingOf(context);
    final viewPadding = MediaQuery.viewPaddingOf(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        InfoRow('padding.top', '${padding.top.toStringAsFixed(1)} px'),
        InfoRow('viewPadding.top', '${viewPadding.top.toStringAsFixed(1)} px'),
        const SizedBox(height: 8),
        const Text(
          'padding.top учитывает перекрытие клавиатурой, '
          'viewPadding.top — исходный вырез или статус-бар.',
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// 27. Скрытие клавиатуры
// ---------------------------------------------------------------------------

class _UnfocusDemo extends StatefulWidget {
  const _UnfocusDemo();

  @override
  State<_UnfocusDemo> createState() => _UnfocusDemoState();
}

class _UnfocusDemoState extends State<_UnfocusDemo> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => FocusScope.of(context).unfocus(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextField(
            controller: _controller,
            decoration: const InputDecoration(
              labelText: 'Текст',
              helperText: 'Нажмите на поле, затем на пустую область ниже',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            height: 80,
            alignment: Alignment.center,
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: scheme.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              'Пустая область — нажмите, чтобы скрыть клавиатуру',
              textAlign: TextAlign.center,
              style: TextStyle(color: scheme.onSurfaceVariant),
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// 28. Аргументы маршрута
// ---------------------------------------------------------------------------

class _RouteArgumentsDemo extends StatelessWidget {
  const _RouteArgumentsDemo();

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: FilledButton.icon(
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute<void>(
              settings: const RouteSettings(
                arguments: 'Сообщение из Block3Screen',
              ),
              builder: (_) => const _ArgumentsScreen(),
            ),
          );
        },
        icon: const Icon(Icons.open_in_new),
        label: const Text('Открыть экран с аргументом'),
      ),
    );
  }
}

class _ArgumentsScreen extends StatelessWidget {
  const _ArgumentsScreen();

  @override
  Widget build(BuildContext context) {
    final arguments = ModalRoute.of(context)!.settings.arguments as String?;

    return Scaffold(
      appBar: AppBar(title: const Text('Экран маршрута')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Аргумент из RouteSettings:'),
            const SizedBox(height: 8),
            Text(
              arguments ?? 'Аргумент не передан',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// 29. Диалог выбора цвета
// ---------------------------------------------------------------------------

const _swatchColors = <Color>[
  Colors.red,
  Colors.green,
  Colors.blue,
  Colors.orange,
];

Future<Color?> _showColorPickerDialog(BuildContext context) {
  return showDialog<Color>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: const Text('Выберите цвет'),
      content: Wrap(
        spacing: 12,
        runSpacing: 12,
        children: [
          for (final color in _swatchColors)
            InkWell(
              borderRadius: BorderRadius.circular(28),
              onTap: () => Navigator.of(dialogContext).pop(color),
              child: Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: color,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.black26),
                ),
              ),
            ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(dialogContext).pop(),
          child: const Text('Закрыть'),
        ),
      ],
    ),
  );
}

class _ColorPickerDemo extends StatefulWidget {
  const _ColorPickerDemo();

  @override
  State<_ColorPickerDemo> createState() => _ColorPickerDemoState();
}

class _ColorPickerDemoState extends State<_ColorPickerDemo> {
  Color? _selected;

  Future<void> _pick() async {
    final color = await _showColorPickerDialog(context);
    if (!mounted || color == null) {
      return;
    }
    setState(() => _selected = color);
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final selected = _selected;
    final hex = selected
        ?.toARGB32()
        .toRadixString(16)
        .substring(2)
        .toUpperCase();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        OutlinedButton.icon(
          onPressed: _pick,
          icon: const Icon(Icons.palette_outlined),
          label: const Text('Выбрать цвет'),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: selected ?? scheme.surfaceContainerHighest,
                shape: BoxShape.circle,
                border: Border.all(color: scheme.outline),
              ),
            ),
            const SizedBox(width: 12),
            Text(hex == null ? 'Цвет не выбран' : 'Выбран #$hex'),
          ],
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// 30. Изоляция локальной темы
// ---------------------------------------------------------------------------

class _LocalThemeDemo extends StatelessWidget {
  const _LocalThemeDemo();

  @override
  Widget build(BuildContext context) {
    final base = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Обычная кнопка (без переопределения):'),
        const SizedBox(height: 8),
        FilledButton(onPressed: () {}, child: const Text('Обычная кнопка')),
        const SizedBox(height: 16),
        Theme(
          data: base.copyWith(
            colorScheme: ColorScheme.fromSeed(
              seedColor: Colors.deepOrange,
              brightness: base.brightness,
            ),
          ),
          child: Builder(
            builder: (context) {
              final scheme = Theme.of(context).colorScheme;
              return Card(
                elevation: 0,
                color: scheme.primaryContainer,
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Внутри локальной темы',
                        style: TextStyle(color: scheme.onPrimaryContainer),
                      ),
                      const SizedBox(height: 8),
                      FilledButton(
                        onPressed: () {},
                        child: const Text('Кнопка с локальным цветом'),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
