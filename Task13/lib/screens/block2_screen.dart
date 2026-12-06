import 'dart:async';

import 'package:flutter/services.dart'
    show KeyDownEvent, KeyEvent, LogicalKeyboardKey;
import 'package:material_ui/material_ui.dart';

import '../widgets/lab_widgets.dart';

class Block2Screen extends StatelessWidget {
  const Block2Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Тема 2 · StatefulWidget')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          SectionCard(
            title: '11. Интерактивная кнопка-лайк',
            subtitle: 'Сердце меняет цвет и «пружинит» при нажатии',
            child: _LikeButtonDemo(),
          ),
          SectionCard(
            title: '12. Секундомер',
            subtitle: 'Запуск, пауза и сброс через Timer.periodic',
            child: _StopwatchDemo(),
          ),
          SectionCard(
            title: '13. Аккордеон',
            subtitle: 'Плавное раскрытие скрытого текста',
            child: _AccordionDemo(),
          ),
          SectionCard(
            title: '14. Маска телефона',
            subtitle: 'Автоформат ввода: +7 (999) 123-45-67',
            child: _PhoneMaskDemo(),
          ),
          SectionCard(
            title: '15. Детектор жизненного цикла',
            subtitle: 'WidgetsBindingObserver и последнее состояние',
            child: _LifecycleDemo(),
          ),
          SectionCard(
            title: '16. Счётчик символов',
            subtitle: 'Ограничение 200 символов с обратным отсчётом',
            child: _CharCounterDemo(),
          ),
          SectionCard(
            title: '17. Пользовательские вкладки',
            subtitle: 'Переключение контента без TabBar',
            child: _TabsDemo(),
          ),
          SectionCard(
            title: '18. Слайдер громкости',
            subtitle: 'Иконка зависит от текущего значения',
            child: _VolumeDemo(),
          ),
          SectionCard(
            title: '19. Показ пароля',
            subtitle: 'Переключение obscureText иконкой глаза',
            child: _PasswordDemo(),
          ),
          SectionCard(
            title: '20. Код из SMS',
            subtitle: 'Четыре поля с авто-переходом и Backspace',
            child: _SmsCodeDemo(),
          ),
        ],
      ),
    );
  }
}

// 11. Like button -----------------------------------------------------------

class _LikeButtonDemo extends StatefulWidget {
  const _LikeButtonDemo();

  @override
  State<_LikeButtonDemo> createState() => _LikeButtonDemoState();
}

class _LikeButtonDemoState extends State<_LikeButtonDemo>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 320),
  );

  late final Animation<double> _scale = TweenSequence<double>([
    TweenSequenceItem<double>(
      tween: Tween<double>(
        begin: 1,
        end: 1.35,
      ).chain(CurveTween(curve: Curves.easeOut)),
      weight: 40,
    ),
    TweenSequenceItem<double>(
      tween: Tween<double>(
        begin: 1.35,
        end: 1,
      ).chain(CurveTween(curve: Curves.easeOutBack)),
      weight: 60,
    ),
  ]).animate(_controller);

  bool _liked = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toggle() {
    setState(() => _liked = !_liked);
    _controller.forward(from: 0);
  }

  @override
  Widget build(BuildContext context) {
    final color = _liked ? Colors.red : Colors.grey;
    return Row(
      children: [
        IconButton(
          onPressed: _toggle,
          iconSize: 36,
          tooltip: _liked ? 'Убрать лайк' : 'Поставить лайк',
          icon: ScaleTransition(
            scale: _scale,
            child: Icon(
              _liked ? Icons.favorite : Icons.favorite_border,
              color: color,
            ),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            _liked
                ? 'Вам нравится · лайков: 1'
                : 'Нажмите на сердце · лайков: 0',
            style: TextStyle(color: color, fontWeight: FontWeight.w600),
          ),
        ),
      ],
    );
  }
}

// 12. Stopwatch -------------------------------------------------------------

class _StopwatchDemo extends StatefulWidget {
  const _StopwatchDemo();

  @override
  State<_StopwatchDemo> createState() => _StopwatchDemoState();
}

class _StopwatchDemoState extends State<_StopwatchDemo> {
  final Stopwatch _stopwatch = Stopwatch();
  Timer? _timer;
  Duration _elapsed = Duration.zero;

  @override
  void dispose() {
    _timer?.cancel();
    _stopwatch.stop();
    super.dispose();
  }

  void _start() {
    if (_stopwatch.isRunning) return;
    _stopwatch.start();
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(milliseconds: 50), (_) {
      if (!mounted) return;
      setState(() => _elapsed = _stopwatch.elapsed);
    });
    setState(() {});
  }

  void _pause() {
    if (!_stopwatch.isRunning) return;
    _stopwatch.stop();
    _timer?.cancel();
    _timer = null;
    setState(() => _elapsed = _stopwatch.elapsed);
  }

  void _reset() {
    _timer?.cancel();
    _timer = null;
    _stopwatch
      ..stop()
      ..reset();
    setState(() => _elapsed = Duration.zero);
  }

  String _format(Duration duration) {
    final minutes = duration.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = duration.inSeconds.remainder(60).toString().padLeft(2, '0');
    final hundredths = (duration.inMilliseconds.remainder(1000) ~/ 10)
        .toString()
        .padLeft(2, '0');
    return '$minutes:$seconds.$hundredths';
  }

  @override
  Widget build(BuildContext context) {
    final running = _stopwatch.isRunning;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Center(
          child: Text(
            _format(_elapsed),
            style: const TextStyle(
              fontSize: 40,
              fontWeight: FontWeight.w600,
              fontFamily: 'monospace',
            ),
          ),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            FilledButton.icon(
              onPressed: running ? null : _start,
              icon: const Icon(Icons.play_arrow),
              label: const Text('Старт'),
            ),
            OutlinedButton.icon(
              onPressed: running ? _pause : null,
              icon: const Icon(Icons.pause),
              label: const Text('Пауза'),
            ),
            TextButton.icon(
              onPressed: _reset,
              icon: const Icon(Icons.restart_alt),
              label: const Text('Сброс'),
            ),
          ],
        ),
      ],
    );
  }
}

// 13. Accordion -------------------------------------------------------------

class _AccordionDemo extends StatefulWidget {
  const _AccordionDemo();

  @override
  State<_AccordionDemo> createState() => _AccordionDemoState();
}

class _AccordionDemoState extends State<_AccordionDemo> {
  bool _open = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: () => setState(() => _open = !_open),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
            decoration: BoxDecoration(
              color: theme.colorScheme.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    'Что такое StatefulWidget?',
                    style: theme.textTheme.titleSmall,
                  ),
                ),
                AnimatedRotation(
                  turns: _open ? 0.5 : 0,
                  duration: const Duration(milliseconds: 250),
                  child: const Icon(Icons.expand_more),
                ),
              ],
            ),
          ),
        ),
        AnimatedCrossFade(
          duration: const Duration(milliseconds: 250),
          sizeCurve: Curves.easeInOut,
          crossFadeState: _open
              ? CrossFadeState.showSecond
              : CrossFadeState.showFirst,
          firstChild: const SizedBox(width: double.infinity, height: 0),
          secondChild: Padding(
            padding: const EdgeInsets.only(top: 10),
            child: Text(
              'Это виджет, который хранит изменяемое состояние и перестраивает '
              'интерфейс через setState. Состояние живёт в объекте State, '
              'поэтому ввод, таймеры и анимации сохраняются между сборками.',
              style: theme.textTheme.bodyMedium,
            ),
          ),
        ),
      ],
    );
  }
}

// 14. Phone mask ------------------------------------------------------------

class _PhoneMaskDemo extends StatefulWidget {
  const _PhoneMaskDemo();

  @override
  State<_PhoneMaskDemo> createState() => _PhoneMaskDemoState();
}

class _PhoneMaskDemoState extends State<_PhoneMaskDemo> {
  final TextEditingController _controller = TextEditingController();
  String _formatted = '';

  @override
  void initState() {
    super.initState();
    _controller.addListener(_format);
  }

  @override
  void dispose() {
    _controller
      ..removeListener(_format)
      ..dispose();
    super.dispose();
  }

  void _format() {
    final raw = _controller.text;
    final digits = raw.replaceAll(RegExp(r'\D'), '');
    var national = digits;
    if (national.startsWith('7') || national.startsWith('8')) {
      national = national.substring(1);
    }
    if (national.length > 10) {
      national = national.substring(0, 10);
    }

    final part1 = national.substring(
      0,
      national.length < 3 ? national.length : 3,
    );
    final part2 = national.length > 3
        ? national.substring(3, national.length < 6 ? national.length : 6)
        : '';
    final part3 = national.length > 6
        ? national.substring(6, national.length < 8 ? national.length : 8)
        : '';
    final part4 = national.length > 8 ? national.substring(8) : '';

    var result = '+7';
    if (part1.isNotEmpty) {
      result += ' ($part1';
    }
    if (part2.isNotEmpty) {
      result += ') $part2';
    } else if (national.length >= 3) {
      result += ')';
    }
    if (part3.isNotEmpty) {
      result += '-$part3';
    }
    if (part4.isNotEmpty) {
      result += '-$part4';
    }

    if (result != raw) {
      _controller.value = TextEditingValue(
        text: result,
        selection: TextSelection.collapsed(offset: result.length),
      );
    }
    if (result != _formatted) {
      setState(() => _formatted = result);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          controller: _controller,
          keyboardType: TextInputType.phone,
          decoration: const InputDecoration(
            labelText: 'Телефон',
            hintText: '+7 (999) 123-45-67',
            prefixIcon: Icon(Icons.phone_outlined),
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 10),
        InfoRow('Нормализовано', _formatted.isEmpty ? '—' : _formatted),
        InfoRow('Маска', '+7 (999) 123-45-67'),
      ],
    );
  }
}

// 15. Lifecycle -------------------------------------------------------------

class _LifecycleDemo extends StatefulWidget {
  const _LifecycleDemo();

  @override
  State<_LifecycleDemo> createState() => _LifecycleDemoState();
}

class _LifecycleDemoState extends State<_LifecycleDemo>
    with WidgetsBindingObserver {
  AppLifecycleState? _lastState;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _lastState = WidgetsBinding.instance.lifecycleState;
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);
    if (!mounted) return;
    setState(() => _lastState = state);
  }

  String _label(AppLifecycleState? state) => switch (state) {
    AppLifecycleState.resumed => 'resumed — приложение активно',
    AppLifecycleState.inactive => 'inactive — теряет фокус',
    AppLifecycleState.hidden => 'hidden — скрыто',
    AppLifecycleState.paused => 'paused — работает в фоне',
    AppLifecycleState.detached => 'detached — остановлено',
    null => 'ещё не получено',
  };

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(Icons.phonelink_ring, color: scheme.primary),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                _label(_lastState),
                style: Theme.of(context).textTheme.bodyLarge,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        const Text(
          'Сверните и разверните приложение, чтобы увидеть смену состояния.',
          style: TextStyle(fontSize: 12, color: Colors.black54),
        ),
      ],
    );
  }
}

// 16. Character counter -----------------------------------------------------

class _CharCounterDemo extends StatefulWidget {
  const _CharCounterDemo();

  @override
  State<_CharCounterDemo> createState() => _CharCounterDemoState();
}

class _CharCounterDemoState extends State<_CharCounterDemo> {
  static const int _limit = 200;
  final TextEditingController _controller = TextEditingController();
  int _length = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _clear() {
    _controller.clear();
    setState(() => _length = 0);
  }

  @override
  Widget build(BuildContext context) {
    final remaining = _limit - _length;
    final scheme = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextField(
          controller: _controller,
          maxLength: _limit,
          minLines: 3,
          maxLines: 5,
          onChanged: (value) => setState(() => _length = value.length),
          decoration: InputDecoration(
            labelText: 'Ваш отзыв',
            alignLabelWithHint: true,
            border: const OutlineInputBorder(),
            counterText: '',
            helperText: 'Осталось $remaining из $_limit',
            helperStyle: TextStyle(color: remaining == 0 ? scheme.error : null),
          ),
        ),
        const SizedBox(height: 4),
        Align(
          alignment: Alignment.centerRight,
          child: TextButton.icon(
            onPressed: _length == 0 ? null : _clear,
            icon: const Icon(Icons.clear, size: 18),
            label: const Text('Очистить'),
          ),
        ),
      ],
    );
  }
}

// 17. Custom tabs -----------------------------------------------------------

class _TabsDemo extends StatefulWidget {
  const _TabsDemo();

  @override
  State<_TabsDemo> createState() => _TabsDemoState();
}

class _TabsDemoState extends State<_TabsDemo> {
  static const List<String> _titles = ['Описание', 'Детали', 'Отзывы'];
  static const List<String> _bodies = [
    'Учебный набор виджетов Flutter: карточки, списки и интерактивные демо.',
    'Материал: Material 3, StatefulWidget, анимации и контроллеры ввода.',
    '«Удобно, что все примеры собраны на одном экране», — студент.',
  ];

  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            for (var i = 0; i < _titles.length; i++)
              Expanded(
                child: Padding(
                  padding: EdgeInsets.only(
                    right: i == _titles.length - 1 ? 0 : 8,
                  ),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(10),
                    onTap: () => setState(() => _index = i),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      curve: Curves.easeInOut,
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: _index == i
                            ? scheme.primary
                            : scheme.surfaceContainerHighest,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        _titles[i],
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: _index == i
                              ? scheme.onPrimary
                              : scheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 12),
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 250),
          child: Container(
            key: ValueKey(_index),
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: scheme.surfaceContainerHighest.withValues(alpha: 0.5),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(_bodies[_index]),
          ),
        ),
      ],
    );
  }
}

// 18. Volume slider ---------------------------------------------------------

class _VolumeDemo extends StatefulWidget {
  const _VolumeDemo();

  @override
  State<_VolumeDemo> createState() => _VolumeDemoState();
}

class _VolumeDemoState extends State<_VolumeDemo> {
  double _volume = 0.5;

  IconData get _icon {
    if (_volume <= 0) return Icons.volume_off;
    if (_volume < 0.5) return Icons.volume_down;
    return Icons.volume_up;
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(_icon, size: 32, color: scheme.primary),
            const SizedBox(width: 8),
            Expanded(
              child: Slider(
                value: _volume,
                onChanged: (value) => setState(() => _volume = value),
              ),
            ),
            SizedBox(
              width: 48,
              child: Text(
                '${(_volume * 100).round()}%',
                textAlign: TextAlign.end,
              ),
            ),
          ],
        ),
        Text(
          _volume <= 0
              ? 'Звук выключен'
              : 'Громкость: ${(_volume * 100).round()}%',
          style: const TextStyle(fontSize: 12, color: Colors.black54),
        ),
      ],
    );
  }
}

// 19. Password visibility ---------------------------------------------------

class _PasswordDemo extends StatefulWidget {
  const _PasswordDemo();

  @override
  State<_PasswordDemo> createState() => _PasswordDemoState();
}

class _PasswordDemoState extends State<_PasswordDemo> {
  final TextEditingController _controller = TextEditingController();
  bool _obscure = true;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: _controller,
      obscureText: _obscure,
      autocorrect: false,
      enableSuggestions: false,
      decoration: InputDecoration(
        labelText: 'Пароль',
        hintText: 'Введите пароль',
        border: const OutlineInputBorder(),
        prefixIcon: const Icon(Icons.lock_outline),
        suffixIcon: IconButton(
          onPressed: () => setState(() => _obscure = !_obscure),
          tooltip: _obscure ? 'Показать пароль' : 'Скрыть пароль',
          icon: Icon(
            _obscure
                ? Icons.visibility_outlined
                : Icons.visibility_off_outlined,
          ),
        ),
      ),
    );
  }
}

// 20. SMS code --------------------------------------------------------------

class _SmsCodeDemo extends StatefulWidget {
  const _SmsCodeDemo();

  @override
  State<_SmsCodeDemo> createState() => _SmsCodeDemoState();
}

class _SmsCodeDemoState extends State<_SmsCodeDemo> {
  static const int _length = 4;
  late final List<TextEditingController> _controllers;
  late final List<FocusNode> _focusNodes;

  @override
  void initState() {
    super.initState();
    _controllers = List.generate(_length, (_) => TextEditingController());
    _focusNodes = List.generate(
      _length,
      (index) =>
          FocusNode(onKeyEvent: (node, event) => _handleKey(index, event)),
    );
  }

  @override
  void dispose() {
    for (final controller in _controllers) {
      controller.dispose();
    }
    for (final focusNode in _focusNodes) {
      focusNode.dispose();
    }
    super.dispose();
  }

  KeyEventResult _handleKey(int index, KeyEvent event) {
    if (event is KeyDownEvent &&
        event.logicalKey == LogicalKeyboardKey.backspace &&
        index > 0 &&
        _controllers[index].text.isEmpty) {
      _controllers[index - 1].clear();
      _focusNodes[index - 1].requestFocus();
      setState(() {});
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  void _onChanged(int index, String value) {
    final digits = value.replaceAll(RegExp(r'\D'), '');
    if (digits.isEmpty) {
      _controllers[index].clear();
      if (index > 0) {
        _focusNodes[index - 1].requestFocus();
        final previous = _controllers[index - 1];
        previous.selection = TextSelection.collapsed(
          offset: previous.text.length,
        );
      }
      setState(() {});
      return;
    }

    var cursor = index;
    for (var i = 0; i < digits.length && cursor < _length; i++, cursor++) {
      _controllers[cursor].value = TextEditingValue(
        text: digits[i],
        selection: const TextSelection.collapsed(offset: 1),
      );
    }
    if (cursor < _length) {
      _focusNodes[cursor].requestFocus();
    } else {
      _focusNodes[_length - 1].unfocus();
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final code = _controllers.map((controller) => controller.text).join();
    final complete = code.length == _length;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            for (var i = 0; i < _length; i++) ...[
              if (i > 0) const SizedBox(width: 10),
              Expanded(
                child: TextField(
                  controller: _controllers[i],
                  focusNode: _focusNodes[i],
                  keyboardType: TextInputType.number,
                  textAlign: TextAlign.center,
                  maxLength: 1,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w600,
                  ),
                  decoration: const InputDecoration(
                    counterText: '',
                    border: OutlineInputBorder(),
                    contentPadding: EdgeInsets.symmetric(vertical: 14),
                  ),
                  onChanged: (value) => _onChanged(i, value),
                ),
              ),
            ],
          ],
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Icon(
              complete ? Icons.check_circle : Icons.sms_outlined,
              size: 20,
              color: complete ? Colors.green : scheme.primary,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                complete ? 'Код введён: $code' : 'Введите $_length цифры кода',
              ),
            ),
          ],
        ),
      ],
    );
  }
}
