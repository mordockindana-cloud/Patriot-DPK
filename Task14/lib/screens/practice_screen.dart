import 'package:flutter/services.dart' show FilteringTextInputFormatter;
import 'package:material_ui/material_ui.dart';

import '../widgets/lab_widgets.dart';

class PracticeScreen extends StatelessWidget {
  const PracticeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Закрепление тем · 25 заданий')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Card(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                '25 небольших упражнений: по 5 на каждую тему. '
                'Раскройте тему и проверьте каждый пример.',
              ),
            ),
          ),
          _ThemeGroup(
            title: 'Тема 1 · Контейнеры',
            subtitle: '5 заданий',
            children: [
              _Exercise(
                title: '1.1 Квадрат 120×120 с градиентом',
                child: Container(
                  width: 120,
                  height: 120,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Color(0xFF2196F3), Color(0xFF9C27B0)],
                    ),
                    borderRadius: BorderRadius.all(Radius.circular(24)),
                  ),
                  child: Text(
                    '120×120',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              _Exercise(
                title: '1.2 Padding вместо margin',
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            children: [
                              Container(
                                height: 56,
                                margin: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: Theme.of(context).colorScheme.primary
                                      .withValues(alpha: 0.65),
                                  borderRadius: const BorderRadius.all(
                                    Radius.circular(10),
                                  ),
                                ),
                              ),
                              const Text(
                                'margin снаружи',
                                style: TextStyle(fontSize: 12),
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Column(
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(8),
                                child: Container(
                                  height: 56,
                                  decoration: BoxDecoration(
                                    color: Theme.of(context)
                                        .colorScheme
                                        .tertiary
                                        .withValues(alpha: 0.65),
                                    borderRadius: const BorderRadius.all(
                                      Radius.circular(10),
                                    ),
                                  ),
                                ),
                              ),
                              const Text(
                                'Padding внутри',
                                style: TextStyle(fontSize: 12),
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const DemoCaption(
                      'margin добавляет отступ снаружи декоративного контейнера, '
                      'Padding — внутри: фон и границы остаются на месте.',
                    ),
                  ],
                ),
              ),
              const _Exercise(
                title: '1.3 Бейдж в правом верхнем углу',
                child: SizedBox(
                  width: 160,
                  height: 100,
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Positioned.fill(
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            color: Color(0xFFE0E0E0),
                            borderRadius: BorderRadius.all(Radius.circular(16)),
                          ),
                        ),
                      ),
                      Positioned(
                        top: -6,
                        right: -6,
                        child: CircleAvatar(
                          radius: 14,
                          backgroundColor: Colors.red,
                          child: Text(
                            '3',
                            style: TextStyle(color: Colors.white, fontSize: 12),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const _Exercise(
                title: '1.4 SizedBox(height: 24) между полями',
                child: Column(
                  children: [
                    TextField(
                      decoration: InputDecoration(
                        labelText: 'Имя',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    SizedBox(height: 24),
                    TextField(
                      decoration: InputDecoration(
                        labelText: 'Фамилия',
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ],
                ),
              ),
              _Exercise(
                title: '1.5 Круглый аватар через BoxShape.circle',
                child: Container(
                  width: 80,
                  height: 80,
                  alignment: Alignment.center,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      colors: [Color(0xFF26A69A), Color(0xFF1E88E5)],
                    ),
                  ),
                  child: Icon(Icons.person, color: Colors.white, size: 40),
                ),
              ),
            ],
          ),
          _ThemeGroup(
            title: 'Тема 2 · Row, Stack и Wrap',
            subtitle: '5 заданий',
            children: [
              _Exercise(
                title: '2.1 Row с логотипом и профилем',
                child: Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.primary
                            .withValues(alpha: 0.12),
                        borderRadius: const BorderRadius.all(
                          Radius.circular(12),
                        ),
                      ),
                      child: Icon(
                        Icons.auto_awesome,
                        color: Theme.of(context).colorScheme.primary,
                        size: 22,
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Text(
                      'MyApp',
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 16,
                      ),
                    ),
                    const Spacer(),
                    const CircleAvatar(
                      radius: 18,
                      child: Icon(Icons.person, size: 20),
                    ),
                  ],
                ),
              ),
              _Exercise(
                title: '2.2 Пропорция 25% / 75%',
                child: SizedBox(
                  height: 64,
                  child: Row(
                    children: [
                      Expanded(
                        child: Container(
                          alignment: Alignment.center,
                          decoration: const BoxDecoration(
                            color: Color(0xFF26A69A),
                            borderRadius: BorderRadius.all(Radius.circular(12)),
                          ),
                          child: Text(
                            '25%',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 8),
                      Expanded(
                        flex: 3,
                        child: Container(
                          alignment: Alignment.center,
                          decoration: const BoxDecoration(
                            color: Color(0xFF5C6BC0),
                            borderRadius: BorderRadius.all(Radius.circular(12)),
                          ),
                          child: Text(
                            '75%',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const _Exercise(
                title: '2.3 Исправление RenderFlex Overflow',
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            'Очень длинный заголовок товара, который '
                            'не помещается в одну строку',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        SizedBox(width: 8),
                        Icon(Icons.star, color: Colors.amber),
                      ],
                    ),
                    DemoCaption(
                      'Без Expanded длинный текст вызвал бы RenderFlex Overflow.',
                    ),
                  ],
                ),
              ),
              const _Exercise(
                title: '2.4 Баннер со слоями Stack',
                child: SizedBox(
                  height: 150,
                  child: ClipRRect(
                    borderRadius: BorderRadius.all(Radius.circular(16)),
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [Color(0xFF1565C0), Color(0xFF42A5F5)],
                            ),
                          ),
                        ),
                        Positioned.fill(
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.center,
                                end: Alignment.bottomCenter,
                                colors: [Colors.transparent, Color(0x8A000000)],
                              ),
                            ),
                            child: Align(
                              alignment: Alignment.bottomLeft,
                              child: Padding(
                                padding: EdgeInsets.all(14),
                                child: Text(
                                  'Летняя распродажа',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 18,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const _Exercise(
                title: '2.5 Облако из 12 тегов',
                child: Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    Chip(label: Text('Flutter')),
                    Chip(label: Text('Dart')),
                    Chip(label: Text('UI')),
                    Chip(label: Text('Анимации')),
                    Chip(label: Text('Сетки')),
                    Chip(label: Text('Навигация')),
                    Chip(label: Text('Состояние')),
                    Chip(label: Text('Тесты')),
                    Chip(label: Text('Вёрстка')),
                    Chip(label: Text('Дизайн')),
                    Chip(label: Text('API')),
                    Chip(label: Text('Релиз')),
                  ],
                ),
              ),
            ],
          ),
          _ThemeGroup(
            title: 'Тема 3 · Прокрутка и списки',
            subtitle: '5 заданий',
            children: [
              _Exercise(
                title: '3.1 Форма в SingleChildScrollView',
                child: SizedBox(
                  height: 230,
                  child: SingleChildScrollView(
                    keyboardDismissBehavior:
                        ScrollViewKeyboardDismissBehavior.onDrag,
                    child: Column(
                      children: [
                        for (var i = 1; i <= 10; i++) ...[
                          if (i > 1) const SizedBox(height: 12),
                          TextField(
                            decoration: InputDecoration(
                              labelText: 'Поле $i',
                              border: const OutlineInputBorder(),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
              _Exercise(
                title: '3.2 Виртуализированный список на 10 000 строк',
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: 220,
                      child: ListView.builder(
                        itemCount: 10000,
                        itemBuilder: (context, index) {
                          final number = index + 1;
                          return ListTile(
                            dense: true,
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 4,
                            ),
                            leading: CircleAvatar(
                              radius: 14,
                              child: Text(
                                '$number',
                                style: const TextStyle(fontSize: 9),
                              ),
                            ),
                            title: Text('Строка $number'),
                          );
                        },
                      ),
                    ),
                    const DemoCaption(
                      'ListView.builder создаёт только видимые строки, '
                      'поэтому 10 000 элементов листаются плавно.',
                    ),
                  ],
                ),
              ),
              _Exercise(
                title: '3.3 Сетка фотогалереи 3×3',
                child: SizedBox(
                  height: 240,
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      final cellWidth = (constraints.maxWidth - 12) / 3;
                      return GridView.count(
                        crossAxisCount: 3,
                        mainAxisSpacing: 6,
                        crossAxisSpacing: 6,
                        physics: const NeverScrollableScrollPhysics(),
                        childAspectRatio: cellWidth / 76,
                        children: [
                          for (var i = 0; i < 9; i++)
                            Container(
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                  colors: [
                                    Color.lerp(
                                      const Color(0xFF00897B),
                                      const Color(0xFF3949AB),
                                      i / 8,
                                    )!,
                                    Color.lerp(
                                      const Color(0xFF4DD0E1),
                                      const Color(0xFF9575CD),
                                      i / 8,
                                    )!,
                                  ],
                                ),
                                borderRadius: const BorderRadius.all(
                                  Radius.circular(10),
                                ),
                              ),
                              child: const Icon(
                                Icons.image_outlined,
                                color: Colors.white,
                                size: 26,
                              ),
                            ),
                        ],
                      );
                    },
                  ),
                ),
              ),
              _Exercise(
                title: '3.4 Горизонтальные Stories',
                child: SizedBox(
                  height: 110,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: 8,
                    itemBuilder: (context, index) => Padding(
                      padding: const EdgeInsets.only(right: 12),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 64,
                            height: 64,
                            padding: const EdgeInsets.all(2),
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: LinearGradient(
                                colors: [Color(0xFFFF8A65), Color(0xFFBA68C8)],
                              ),
                            ),
                            child: CircleAvatar(
                              backgroundColor: Colors.white,
                              child: Text('${index + 1}'),
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'Story ${index + 1}',
                            style: const TextStyle(fontSize: 12),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              const _Exercise(
                title: '3.5 Бесконечный скролл с пагинацией',
                child: _PaginationDemo(),
              ),
            ],
          ),
          _ThemeGroup(
            title: 'Тема 4 · Жесты и действия',
            subtitle: '5 заданий',
            children: [
              _Exercise(
                title: '4.1 Три кнопки действий',
                child: Builder(
                  builder: (context) => Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      FilledButton(
                        onPressed: () => ScaffoldMessenger.of(context)
                            .showSnackBar(
                              const SnackBar(content: Text('Товар куплен')),
                            ),
                        child: const Text('Купить'),
                      ),
                      OutlinedButton(
                        onPressed: () => ScaffoldMessenger.of(context)
                            .showSnackBar(
                              const SnackBar(
                                content: Text('Товар добавлен в корзину'),
                              ),
                            ),
                        child: const Text('В корзину'),
                      ),
                      TextButton(
                        onPressed: () => ScaffoldMessenger.of(context)
                            .showSnackBar(
                              const SnackBar(
                                content: Text('Открываем подробности'),
                              ),
                            ),
                        child: const Text('Подробнее'),
                      ),
                    ],
                  ),
                ),
              ),
              const _Exercise(
                title: '4.2 InkWell с чернильным эффектом',
                child: _InkWellDemo(),
              ),
              const _Exercise(
                title: '4.3 Двойной тап',
                child: _DoubleTapDemo(),
              ),
              _Exercise(
                title: '4.4 FloatingActionButton.extended',
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: FloatingActionButton.extended(
                        heroTag: null,
                        onPressed: () => ScaffoldMessenger.of(context)
                            .showSnackBar(
                              const SnackBar(
                                content: Text('Черновик сообщения создан'),
                              ),
                            ),
                        icon: const Icon(Icons.message_outlined),
                        label: const Text('Написать сообщение'),
                      ),
                    ),
                    const DemoCaption(
                      'FAB.extended можно разместить и в теле экрана — '
                      'он работает без слота floatingActionButton.',
                    ),
                  ],
                ),
              ),
              const _Exercise(
                title: '4.5 Перетаскиваемый маркер onPanUpdate',
                child: _DragMarkerDemo(),
              ),
            ],
          ),
          _ThemeGroup(
            title: 'Тема 5 · Поля ввода и формы',
            subtitle: '5 заданий',
            children: [
              const _Exercise(
                title: '5.1 Пароль ≥ 8 знаков и цифра',
                child: _PasswordFormDemo(),
              ),
              const _Exercise(
                title: '5.2 Стилизованное поле с очисткой',
                child: _PromoFieldDemo(),
              ),
              const _Exercise(
                title: '5.3 SwitchListTile Push-уведомления',
                child: _NotificationSwitchDemo(),
              ),
              const _Exercise(
                title: '5.4 DropdownMenu выбора города',
                child: _CityDropdownDemo(),
              ),
              const _Exercise(
                title: '5.5 Маскированный ввод суммы',
                child: _AmountFieldDemo(),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ThemeGroup extends StatelessWidget {
  const _ThemeGroup({
    required this.title,
    required this.subtitle,
    required this.children,
  });

  final String title;
  final String subtitle;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      clipBehavior: Clip.antiAlias,
      child: ExpansionTile(
        initiallyExpanded: true,
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Text(subtitle),
        children: children,
      ),
    );
  }
}

class _Exercise extends StatelessWidget {
  const _Exercise({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: Theme.of(context).textTheme.titleSmall
                ?.copyWith(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),
          child,
          const Divider(height: 24),
        ],
      ),
    );
  }
}

class _PaginationDemo extends StatefulWidget {
  const _PaginationDemo();

  @override
  State<_PaginationDemo> createState() => _PaginationDemoState();
}

class _PaginationDemoState extends State<_PaginationDemo> {
  static const int _maxItems = 200;
  static const int _pageSize = 20;

  final ScrollController _controller = ScrollController();
  int _count = 30;

  @override
  void initState() {
    super.initState();
    _controller.addListener(_onScroll);
  }

  void _onScroll() {
    if (!_controller.hasClients) {
      return;
    }
    final position = _controller.position;
    if (position.pixels >= position.maxScrollExtent * 0.9 &&
        _count < _maxItems) {
      setState(() {
        _count += _pageSize;
        if (_count > _maxItems) {
          _count = _maxItems;
        }
      });
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 220,
          child: ListView.builder(
            controller: _controller,
            itemCount: _count,
            itemBuilder: (context, index) => ListTile(
              dense: true,
              contentPadding: const EdgeInsets.symmetric(horizontal: 4),
              title: Text('Элемент ${index + 1}'),
            ),
          ),
        ),
        DemoCaption(
          'Загружено: $_count · прокрутите до конца, чтобы догрузить ещё',
        ),
      ],
    );
  }
}

class _InkWellDemo extends StatefulWidget {
  const _InkWellDemo();

  @override
  State<_InkWellDemo> createState() => _InkWellDemoState();
}

class _InkWellDemoState extends State<_InkWellDemo> {
  int _taps = 0;

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;
    return Material(
      color: primary.withValues(alpha: 0.07),
      borderRadius: const BorderRadius.all(Radius.circular(12)),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        borderRadius: const BorderRadius.all(Radius.circular(12)),
        splashColor: primary.withValues(alpha: 0.2),
        highlightColor: primary.withValues(alpha: 0.08),
        onTap: () => setState(() => _taps++),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Icon(Icons.touch_app, color: primary),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Кликни по карточке',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                    Text('Нажатий: $_taps'),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DoubleTapDemo extends StatefulWidget {
  const _DoubleTapDemo();

  @override
  State<_DoubleTapDemo> createState() => _DoubleTapDemoState();
}

class _DoubleTapDemoState extends State<_DoubleTapDemo> {
  int _likes = 0;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onDoubleTap: () => setState(() => _likes++),
      child: Container(
        height: 90,
        width: double.infinity,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: Colors.pink.withValues(alpha: 0.08),
          borderRadius: const BorderRadius.all(Radius.circular(16)),
          border: Border.all(color: Colors.pink.withValues(alpha: 0.25)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.favorite, color: Colors.pink, size: 28),
            const SizedBox(height: 4),
            Text('Лайков: $_likes'),
            const Text(
              'двойной клик',
              style: TextStyle(fontSize: 12, color: Colors.black54),
            ),
          ],
        ),
      ),
    );
  }
}

class _DragMarkerDemo extends StatefulWidget {
  const _DragMarkerDemo();

  @override
  State<_DragMarkerDemo> createState() => _DragMarkerDemoState();
}

class _DragMarkerDemoState extends State<_DragMarkerDemo> {
  double _x = 16;
  double _y = 16;

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.primary;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: double.infinity,
          height: 220,
          child: LayoutBuilder(
            builder: (context, constraints) {
              final maxX = (constraints.maxWidth - 56).clamp(
                0.0,
                double.infinity,
              );
              const maxY = 164.0;
              return Stack(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: color.withValues(alpha: 0.06),
                      borderRadius: const BorderRadius.all(Radius.circular(16)),
                    ),
                  ),
                  Positioned(
                    left: _x.clamp(0.0, maxX).toDouble(),
                    top: _y.clamp(0.0, maxY).toDouble(),
                    child: GestureDetector(
                      onPanUpdate: (details) {
                        setState(() {
                          _x = (_x + details.delta.dx)
                              .clamp(0.0, maxX)
                              .toDouble();
                          _y = (_y + details.delta.dy)
                              .clamp(0.0, maxY)
                              .toDouble();
                        });
                      },
                      child: Container(
                        width: 56,
                        height: 56,
                        decoration: BoxDecoration(
                          color: color,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.drag_indicator,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
        const DemoCaption(
          'Потяните маркер: координаты ограничены границами области 220 px.',
        ),
      ],
    );
  }
}

class _PasswordFormDemo extends StatefulWidget {
  const _PasswordFormDemo();

  @override
  State<_PasswordFormDemo> createState() => _PasswordFormDemoState();
}

class _PasswordFormDemoState extends State<_PasswordFormDemo> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextFormField(
            controller: _controller,
            obscureText: true,
            decoration: const InputDecoration(
              labelText: 'Пароль',
              prefixIcon: Icon(Icons.lock_outline),
              border: OutlineInputBorder(),
            ),
            validator: (value) {
              final text = value ?? '';
              if (text.length < 8) {
                return 'Минимум 8 знаков';
              }
              if (!text.contains(RegExp(r'\d'))) {
                return 'Нужна хотя бы одна цифра';
              }
              return null;
            },
          ),
          const SizedBox(height: 12),
          FilledButton(
            onPressed: () {
              if (_formKey.currentState?.validate() ?? false) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Пароль надёжный')),
                );
              }
            },
            child: const Text('Проверить'),
          ),
        ],
      ),
    );
  }
}

class _PromoFieldDemo extends StatefulWidget {
  const _PromoFieldDemo();

  @override
  State<_PromoFieldDemo> createState() => _PromoFieldDemoState();
}

class _PromoFieldDemoState extends State<_PromoFieldDemo> {
  final TextEditingController _controller = TextEditingController();
  String _text = '';

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: _controller,
      onChanged: (value) => setState(() => _text = value),
      decoration: InputDecoration(
        hintText: 'Введите промокод',
        prefixIcon: const Icon(Icons.local_offer_outlined),
        suffixIcon: _text.isEmpty
            ? null
            : IconButton(
                tooltip: 'Очистить',
                icon: const Icon(Icons.clear),
                onPressed: () {
                  _controller.clear();
                  setState(() => _text = '');
                },
              ),
        border: const OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(14)),
        ),
      ),
    );
  }
}

class _NotificationSwitchDemo extends StatefulWidget {
  const _NotificationSwitchDemo();

  @override
  State<_NotificationSwitchDemo> createState() =>
      _NotificationSwitchDemoState();
}

class _NotificationSwitchDemoState extends State<_NotificationSwitchDemo> {
  bool _enabled = true;

  @override
  Widget build(BuildContext context) {
    return SwitchListTile(
      value: _enabled,
      onChanged: (value) => setState(() => _enabled = value),
      title: const Text('Push-уведомления'),
      subtitle: const Text('Новости и статусы заказов'),
      secondary: const Icon(Icons.notifications_outlined),
      contentPadding: EdgeInsets.zero,
    );
  }
}

class _CityDropdownDemo extends StatefulWidget {
  const _CityDropdownDemo();

  @override
  State<_CityDropdownDemo> createState() => _CityDropdownDemoState();
}

class _CityDropdownDemoState extends State<_CityDropdownDemo> {
  String _city = 'Москва';

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth < 260
                ? constraints.maxWidth
                : 260.0;
            return DropdownMenu<String>(
              width: width,
              initialSelection: _city,
              label: const Text('Город доставки'),
              dropdownMenuEntries: const [
                DropdownMenuEntry(value: 'Москва', label: 'Москва'),
                DropdownMenuEntry(
                  value: 'Санкт-Петербург',
                  label: 'Санкт-Петербург',
                ),
                DropdownMenuEntry(value: 'Казань', label: 'Казань'),
              ],
              onSelected: (value) {
                if (value != null) {
                  setState(() => _city = value);
                }
              },
            );
          },
        ),
        const SizedBox(height: 8),
        Text('Выбран: $_city'),
      ],
    );
  }
}

class _AmountFieldDemo extends StatefulWidget {
  const _AmountFieldDemo();

  @override
  State<_AmountFieldDemo> createState() => _AmountFieldDemoState();
}

class _AmountFieldDemoState extends State<_AmountFieldDemo> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final amount = _controller.text.isEmpty ? '0' : _controller.text;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          controller: _controller,
          keyboardType: TextInputType.number,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          onChanged: (_) => setState(() {}),
          decoration: const InputDecoration(
            labelText: 'Сумма платежа',
            suffixText: '₽',
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 8),
        Text('К оплате: $amount ₽'),
      ],
    );
  }
}
