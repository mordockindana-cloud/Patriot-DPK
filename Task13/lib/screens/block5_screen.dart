import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../widgets/lab_widgets.dart';

class Block5Screen extends StatelessWidget {
  const Block5Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Тема 5 · Scaffold')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          SectionCard(
            title: '41. Профиль с растягивающейся шапкой',
            subtitle: 'SliverAppBar + FlexibleSpaceBar',
            child: _CollapsingProfileDemo(),
          ),
          SectionCard(
            title: '42. Плавающая нижняя шторка',
            subtitle: 'Scaffold.bottomSheet над BottomNavigationBar',
            child: _PersistentSheetLauncher(),
          ),
          SectionCard(
            title: '43. Экран с двумя FAB',
            subtitle: 'Row(mainAxisSize: min) и уникальные heroTag',
            child: _TwoFabDemo(),
          ),
          SectionCard(
            title: '44. Настройки с секциями',
            subtitle: 'Сгруппированные ListTile и переключатели',
            child: _GroupedSettingsDemo(),
          ),
          SectionCard(
            title: '45. Шапка с волной',
            subtitle: 'ClipPath + CustomClipper',
            child: _WavyHeaderDemo(),
          ),
          SectionCard(
            title: '46. Заказ с закрепленным подвалом',
            subtitle: 'Expanded(ListView) + фиксированная панель оплаты',
            child: _CheckoutDemo(),
          ),
          SectionCard(
            title: '47. Полноэкранный оверлей загрузки',
            subtitle: 'Stack + Positioned.fill + CircularProgressIndicator',
            child: _LoadingOverlayDemo(),
          ),
          SectionCard(
            title: '48. Drawer с анимацией профиля',
            subtitle: 'UserAccountsDrawerHeader + AnimatedContainer',
            child: _DrawerDemoLauncher(),
          ),
          SectionCard(
            title: '49. Вложенные навигаторы',
            subtitle: 'Navigator с onGenerateRoute внутри карточки',
            child: _NestedNavigatorDemo(),
          ),
          SectionCard(
            title: '50. Экран мобильного банка',
            subtitle: 'AppBar, PageView, быстрые действия, Dismissible',
            child: _BankDemoLauncher(),
          ),
        ],
      ),
    );
  }
}

class _DemoLauncher extends StatelessWidget {
  const _DemoLauncher({
    required this.icon,
    required this.text,
    required this.label,
    required this.onPressed,
  });

  final IconData icon;
  final String text;
  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: scheme.primaryContainer,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: scheme.onPrimaryContainer),
            ),
            const SizedBox(width: 12),
            Expanded(child: Text(text)),
          ],
        ),
        const SizedBox(height: 12),
        FilledButton.icon(
          onPressed: onPressed,
          icon: const Icon(Icons.open_in_new),
          label: Text(label),
        ),
      ],
    );
  }
}

// 41 -------------------------------------------------------------------------

class _CollapsingProfileDemo extends StatelessWidget {
  const _CollapsingProfileDemo();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 340,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: CustomScrollView(
          physics: const ClampingScrollPhysics(),
          slivers: [
            SliverAppBar(
              pinned: true,
              expandedHeight: 190,
              backgroundColor: const Color(0xFF303F9F),
              foregroundColor: Colors.white,
              actions: [
                IconButton(
                  onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Меню профиля'),
                      duration: Duration(seconds: 1),
                    ),
                  ),
                  icon: const Icon(Icons.more_vert),
                ),
              ],
              flexibleSpace: FlexibleSpaceBar(
                titlePadding: const EdgeInsetsDirectional.only(
                  start: 56,
                  bottom: 14,
                  end: 16,
                ),
                title: const Text(
                  'Анна Смирнова',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                background: Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xFF3949AB), Color(0xFF5E35B1)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                  child: const Center(
                    child: CircleAvatar(
                      radius: 40,
                      backgroundColor: Color(0x33FFFFFF),
                      child: Icon(Icons.person, size: 44, color: Colors.white),
                    ),
                  ),
                ),
              ),
            ),
            SliverList(
              delegate: SliverChildListDelegate([
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
                  child: Card(
                    margin: EdgeInsets.zero,
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const InfoRow('Город', 'Москва'),
                          const InfoRow('Подписка', 'Widgets Lab Pro'),
                          const InfoRow('Заказов', '12'),
                          const InfoRow('Статус', 'Активен'),
                          const SizedBox(height: 10),
                          FilledButton.tonal(
                            onPressed: () => ScaffoldMessenger.of(context)
                                .showSnackBar(
                                  const SnackBar(
                                    content: Text('Редактирование профиля'),
                                    duration: Duration(seconds: 1),
                                  ),
                                ),
                            child: const Text('Редактировать профиль'),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ]),
            ),
          ],
        ),
      ),
    );
  }
}

// 42 -------------------------------------------------------------------------

class _PersistentSheetLauncher extends StatelessWidget {
  const _PersistentSheetLauncher();

  @override
  Widget build(BuildContext context) {
    return _DemoLauncher(
      icon: Icons.headphones,
      text:
          'Плеер закреплён в Scaffold.bottomSheet и остаётся над '
          'BottomNavigationBar при переключении вкладок.',
      label: 'Открыть плеер',
      onPressed: () => Navigator.of(context).push(
        MaterialPageRoute<void>(builder: (_) => const _PersistentSheetScreen()),
      ),
    );
  }
}

class _Track {
  const _Track(this.title, this.artist, this.duration);

  final String title;
  final String artist;
  final String duration;
}

class _PersistentSheetScreen extends StatefulWidget {
  const _PersistentSheetScreen();

  @override
  State<_PersistentSheetScreen> createState() => _PersistentSheetScreenState();
}

class _PersistentSheetScreenState extends State<_PersistentSheetScreen> {
  static const _tracks = [
    _Track('Ночной город', 'Анна Смирнова', '3:42'),
    _Track('Северный ветер', 'Дмитрий Орлов', '4:05'),
    _Track('Тихий дождь', 'Полина Ким', '2:58'),
  ];

  bool _playing = true;
  double _progress = 0.42;
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Плеер · bottomSheet')),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _tab,
        onTap: (value) => setState(() => _tab = value),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Главная',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.library_music_outlined),
            activeIcon: Icon(Icons.library_music),
            label: 'Музыка',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'Профиль',
          ),
        ],
      ),
      bottomSheet: _PlayerBar(
        playing: _playing,
        progress: _progress,
        onPlay: () => setState(() => _playing = !_playing),
        onProgress: (value) => setState(() => _progress = value),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 190),
        children: [
          Text(
            'Медиатека',
            style: Theme.of(context).textTheme.titleMedium
                ?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 12),
          for (final track in _tracks)
            Card(
              margin: const EdgeInsets.only(bottom: 8),
              child: ListTile(
                leading: const CircleAvatar(child: Icon(Icons.music_note)),
                title: Text(track.title),
                subtitle: Text(track.artist),
                trailing: Text(track.duration),
              ),
            ),
        ],
      ),
    );
  }
}

class _PlayerBar extends StatelessWidget {
  const _PlayerBar({
    required this.playing,
    required this.progress,
    required this.onPlay,
    required this.onProgress,
  });

  final bool playing;
  final double progress;
  final VoidCallback onPlay;
  final ValueChanged<double> onProgress;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Material(
      elevation: 10,
      color: scheme.surfaceContainerHigh,
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      gradient: const LinearGradient(
                        colors: [Color(0xFF7E57C2), Color(0xFF26C6DA)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                    child: const Icon(Icons.music_note, color: Colors.white),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Ночной город',
                          style: TextStyle(fontWeight: FontWeight.w600),
                        ),
                        Text('Анна Смирнова', style: TextStyle(fontSize: 12)),
                      ],
                    ),
                  ),
                  IconButton.filledTonal(
                    onPressed: onPlay,
                    icon: Icon(playing ? Icons.pause : Icons.play_arrow),
                  ),
                ],
              ),
              Slider(value: progress, onChanged: onProgress),
            ],
          ),
        ),
      ),
    );
  }
}

// 43 -------------------------------------------------------------------------

class _TwoFabDemo extends StatelessWidget {
  const _TwoFabDemo();

  void _show(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), duration: const Duration(seconds: 1)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return SizedBox(
      width: double.infinity,
      height: 300,
      child: Scaffold(
        backgroundColor: scheme.surfaceContainerLow,
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: const [
            Card(
              child: ListTile(
                leading: Icon(Icons.note_alt_outlined),
                title: Text('Список заметок'),
                subtitle: Text('Две FAB с разными heroTag'),
              ),
            ),
            Card(
              child: ListTile(
                leading: Icon(Icons.auto_awesome_outlined),
                title: Text('Быстрые действия'),
                subtitle: Text('Каждая кнопка показывает SnackBar'),
              ),
            ),
          ],
        ),
        floatingActionButton: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            FloatingActionButton.small(
              heroTag: 'task43-edit',
              onPressed: () => _show(context, 'Режим редактирования'),
              child: const Icon(Icons.edit_outlined),
            ),
            const SizedBox(width: 12),
            FloatingActionButton(
              heroTag: 'task43-create',
              onPressed: () => _show(context, 'Новая заметка'),
              child: const Icon(Icons.add),
            ),
          ],
        ),
      ),
    );
  }
}

// 44 -------------------------------------------------------------------------

class _GroupedSettingsDemo extends StatefulWidget {
  const _GroupedSettingsDemo();

  @override
  State<_GroupedSettingsDemo> createState() => _GroupedSettingsDemoState();
}

class _GroupedSettingsDemoState extends State<_GroupedSettingsDemo> {
  bool _push = true;
  bool _news = false;
  bool _wifi = true;

  void _snack(String text) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(text), duration: const Duration(seconds: 1)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Column(
        children: [
          _SettingsGroup(
            title: 'Уведомления',
            children: [
              SwitchListTile(
                secondary: const Icon(Icons.notifications_outlined),
                title: const Text('Push-уведомления'),
                value: _push,
                onChanged: (value) => setState(() => _push = value),
              ),
              SwitchListTile(
                secondary: const Icon(Icons.mark_email_unread_outlined),
                title: const Text('Новости и акции'),
                value: _news,
                onChanged: (value) => setState(() => _news = value),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _SettingsGroup(
            title: 'Соединения',
            children: [
              SwitchListTile(
                secondary: const Icon(Icons.wifi),
                title: const Text('Wi-Fi'),
                subtitle: const Text('Домашняя сеть'),
                value: _wifi,
                onChanged: (value) => setState(() => _wifi = value),
              ),
              ListTile(
                leading: const Icon(Icons.language),
                title: const Text('Язык'),
                subtitle: const Text('Русский'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => _snack('Выбор языка'),
              ),
              ListTile(
                leading: const Icon(Icons.storage_outlined),
                title: const Text('Хранилище'),
                subtitle: const Text('Заполнено 12,4 ГБ'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => _snack('Управление хранилищем'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SettingsGroup extends StatelessWidget {
  const _SettingsGroup({required this.title, required this.children});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 8, bottom: 6),
          child: Text(
            title,
            style: Theme.of(context).textTheme.labelLarge
                ?.copyWith(color: scheme.primary),
          ),
        ),
        ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Material(
            color: scheme.surfaceContainerHighest.withValues(alpha: 0.7),
            child: Column(
              children: [
                for (var i = 0; i < children.length; i++) ...[
                  if (i > 0) const Divider(height: 1, indent: 56),
                  children[i],
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }
}

// 45 -------------------------------------------------------------------------

class _WavyHeaderDemo extends StatelessWidget {
  const _WavyHeaderDemo();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 220,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ClipPath(
            clipper: const _WaveClipper(),
            child: Container(
              height: 150,
              padding: const EdgeInsets.fromLTRB(16, 16, 6, 30),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF00897B), Color(0xFF26A69A)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Row(
                children: [
                  const CircleAvatar(
                    backgroundColor: Color(0x33FFFFFF),
                    child: Icon(Icons.wb_sunny_outlined, color: Colors.white),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Погода',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(height: 2),
                        Text(
                          'Москва · +18 °C',
                          style: TextStyle(color: Colors.white70),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Поиск по городам'),
                        duration: Duration(seconds: 1),
                      ),
                    ),
                    icon: const Icon(Icons.search, color: Colors.white),
                  ),
                  IconButton(
                    onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Настройки погоды'),
                        duration: Duration(seconds: 1),
                      ),
                    ),
                    icon: const Icon(Icons.more_vert, color: Colors.white),
                  ),
                ],
              ),
            ),
          ),
          const Expanded(
            child: Padding(
              padding: EdgeInsets.fromLTRB(16, 8, 16, 0),
              child: Text(
                'Нижняя кромка шапки вырезана через CustomClipper<Path>. '
                'Волна остаётся частью градиентного заголовка.',
                style: TextStyle(color: Colors.black54),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _WaveClipper extends CustomClipper<Path> {
  const _WaveClipper();

  @override
  Path getClip(Size size) {
    final width = size.width;
    final height = size.height;
    return Path()
      ..moveTo(0, 0)
      ..lineTo(width, 0)
      ..lineTo(width, height * 0.78)
      ..cubicTo(
        width * 0.82,
        height * 0.97,
        width * 0.68,
        height * 0.58,
        width * 0.52,
        height * 0.76,
      )
      ..cubicTo(
        width * 0.34,
        height * 0.96,
        width * 0.16,
        height * 0.66,
        0,
        height * 0.86,
      )
      ..close();
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}

// 46 -------------------------------------------------------------------------

class _OrderLineData {
  const _OrderLineData({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.price,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final double price;
}

class _CheckoutDemo extends StatefulWidget {
  const _CheckoutDemo();

  @override
  State<_CheckoutDemo> createState() => _CheckoutDemoState();
}

class _CheckoutDemoState extends State<_CheckoutDemo> {
  static const _items = [
    _OrderLineData(
      icon: Icons.headphones,
      title: 'Наушники Air Wave',
      subtitle: '1 шт · гарантия 1 год',
      price: 7990,
    ),
    _OrderLineData(
      icon: Icons.cable,
      title: 'Кабель USB-C',
      subtitle: '2 шт',
      price: 1290,
    ),
    _OrderLineData(
      icon: Icons.shopping_bag_outlined,
      title: 'Чехол для наушников',
      subtitle: '1 шт',
      price: 890,
    ),
  ];

  double get _total => _items.fold(0.0, (sum, item) => sum + item.price);

  Future<void> _pay(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Подтвердить оплату'),
        content: Text(
          'К оплате ${_money(_total)}. '
          'Списываем с карты •••• 4821?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Отмена'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Оплатить'),
          ),
        ],
      ),
    );
    if (confirmed == true && context.mounted) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Оплата прошла успешно')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return SizedBox(
      width: double.infinity,
      height: 420,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: ColoredBox(
          color: scheme.surfaceContainerLow,
          child: Column(
            children: [
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    Text(
                      'Оформление заказа',
                      style: Theme.of(context).textTheme.titleMedium
                          ?.copyWith(fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(height: 12),
                    for (final item in _items) _OrderRow(item: item),
                    const Divider(height: 24),
                    const ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: Icon(Icons.location_on_outlined),
                      title: Text('Доставка'),
                      subtitle: Text('Москва, ул. Ленина, 10'),
                      trailing: Icon(Icons.chevron_right),
                    ),
                  ],
                ),
              ),
              _CheckoutFooter(total: _total, onPay: () => _pay(context)),
            ],
          ),
        ),
      ),
    );
  }
}

class _OrderRow extends StatelessWidget {
  const _OrderRow({required this.item});

  final _OrderLineData item;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: scheme.secondaryContainer,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              item.icon,
              color: scheme.onSecondaryContainer,
              size: 22,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.title,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                Text(
                  item.subtitle,
                  style: const TextStyle(fontSize: 12, color: Colors.black54),
                ),
              ],
            ),
          ),
          Text(
            _money(item.price),
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}

class _CheckoutFooter extends StatelessWidget {
  const _CheckoutFooter({required this.total, required this.onPay});

  final double total;
  final VoidCallback onPay;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Material(
      elevation: 8,
      color: scheme.surface,
      child: Container(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
        decoration: BoxDecoration(
          border: Border(top: BorderSide(color: scheme.outlineVariant)),
        ),
        child: Row(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Итого',
                  style: TextStyle(fontSize: 12, color: Colors.black54),
                ),
                Text(
                  _money(total),
                  style: Theme.of(context).textTheme.titleLarge
                      ?.copyWith(fontWeight: FontWeight.w700),
                ),
              ],
            ),
            const Spacer(),
            FilledButton.icon(
              onPressed: onPay,
              icon: const Icon(Icons.payment),
              label: const Text('Оплатить'),
            ),
          ],
        ),
      ),
    );
  }
}

String _money(double value) {
  final whole = value.toStringAsFixed(0);
  final buffer = StringBuffer();
  for (var i = 0; i < whole.length; i++) {
    if (i > 0 && (whole.length - i) % 3 == 0) buffer.write(' ');
    buffer.write(whole[i]);
  }
  return '${buffer.toString()} ₽';
}

// 47 -------------------------------------------------------------------------

class _LoadingOverlayDemo extends StatefulWidget {
  const _LoadingOverlayDemo();

  @override
  State<_LoadingOverlayDemo> createState() => _LoadingOverlayDemoState();
}

class _LoadingOverlayDemoState extends State<_LoadingOverlayDemo> {
  bool _loading = false;
  Timer? _timer;

  void _submit() {
    if (_loading) return;
    setState(() => _loading = true);
    _timer?.cancel();
    _timer = Timer(const Duration(milliseconds: 1500), () {
      if (mounted) setState(() => _loading = false);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return SizedBox(
      width: double.infinity,
      height: 260,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Stack(
          children: [
            Positioned.fill(
              child: Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [scheme.primaryContainer, scheme.surface],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Новая заявка',
                      style: Theme.of(context).textTheme.titleMedium
                          ?.copyWith(fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Заполните форму и отправьте её на проверку. '
                      'Оверлей появится поверх содержимого на 1,5 секунды.',
                    ),
                    const Spacer(),
                    FilledButton.icon(
                      onPressed: _submit,
                      icon: const Icon(Icons.send_outlined),
                      label: const Text('Отправить'),
                    ),
                  ],
                ),
              ),
            ),
            if (_loading) ...[
              Positioned.fill(
                child: ModalBarrier(
                  dismissible: false,
                  color: Colors.black.withValues(alpha: 0.45),
                ),
              ),
              Positioned.fill(
                child: Center(
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 26,
                      vertical: 20,
                    ),
                    decoration: BoxDecoration(
                      color: scheme.surface,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        CircularProgressIndicator(),
                        SizedBox(height: 12),
                        Text('Отправляем…'),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// 48 -------------------------------------------------------------------------

class _DrawerDemoLauncher extends StatelessWidget {
  const _DrawerDemoLauncher();

  @override
  Widget build(BuildContext context) {
    return _DemoLauncher(
      icon: Icons.menu_open,
      text:
          'Откройте Drawer с профилем. При раскрытии раздела «Дополнительно» '
          'аватар в шапке плавно уменьшается через AnimatedContainer.',
      label: 'Открыть Drawer',
      onPressed: () => Navigator.of(context).push(
        MaterialPageRoute<void>(builder: (_) => const _DrawerDemoScreen()),
      ),
    );
  }
}

class _DrawerDemoScreen extends StatelessWidget {
  const _DrawerDemoScreen();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Профиль и меню')),
      drawer: const _AnimatedProfileDrawer(),
      body: Builder(
        builder: (context) => Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.menu_open, size: 48),
                const SizedBox(height: 12),
                const Text(
                  'Откройте меню свайпом от левого края или кнопкой ниже.',
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                FilledButton.icon(
                  onPressed: () => Scaffold.of(context).openDrawer(),
                  icon: const Icon(Icons.menu),
                  label: const Text('Открыть Drawer'),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Аватар уменьшится при раскрытии «Дополнительно».',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.black54),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _AnimatedProfileDrawer extends StatefulWidget {
  const _AnimatedProfileDrawer();

  @override
  State<_AnimatedProfileDrawer> createState() => _AnimatedProfileDrawerState();
}

class _AnimatedProfileDrawerState extends State<_AnimatedProfileDrawer> {
  bool _submenuOpen = false;

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          _AnimatedDrawerHeader(compact: _submenuOpen),
          const ListTile(
            leading: Icon(Icons.person_outline),
            title: Text('Профиль'),
          ),
          const ListTile(
            leading: Icon(Icons.credit_card),
            title: Text('Карты'),
          ),
          const Divider(),
          ExpansionTile(
            leading: const Icon(Icons.tune),
            title: const Text('Дополнительно'),
            subtitle: const Text('Аватар уменьшится'),
            onExpansionChanged: (value) => setState(() => _submenuOpen = value),
            children: const [
              ListTile(
                dense: true,
                leading: Icon(Icons.notifications_outlined),
                title: Text('Уведомления'),
              ),
              ListTile(
                dense: true,
                leading: Icon(Icons.lock_outline),
                title: Text('Безопасность'),
              ),
            ],
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.logout),
            title: const Text('Выйти'),
            onTap: () => Scaffold.of(context).closeDrawer(),
          ),
        ],
      ),
    );
  }
}

class _AnimatedDrawerHeader extends StatelessWidget {
  const _AnimatedDrawerHeader({required this.compact});

  final bool compact;

  @override
  Widget build(BuildContext context) {
    return UserAccountsDrawerHeader(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF3949AB), Color(0xFF1E88E5)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      accountName: const Text('Анна Смирнова'),
      accountEmail: const Text('anna@example.com'),
      currentAccountPicture: AnimatedContainer(
        duration: const Duration(milliseconds: 260),
        curve: Curves.easeOutCubic,
        width: compact ? 46 : 68,
        height: compact ? 46 : 68,
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          color: Color(0x33FFFFFF),
        ),
        child: Icon(Icons.person, color: Colors.white, size: compact ? 26 : 38),
      ),
      otherAccountsPictures: const [
        CircleAvatar(
          backgroundColor: Color(0x33FFFFFF),
          child: Icon(Icons.add, color: Colors.white),
        ),
      ],
    );
  }
}

// 49 -------------------------------------------------------------------------

class _NestedNavigatorDemo extends StatefulWidget {
  const _NestedNavigatorDemo();

  @override
  State<_NestedNavigatorDemo> createState() => _NestedNavigatorDemoState();
}

class _NestedNavigatorDemoState extends State<_NestedNavigatorDemo> {
  final GlobalKey<NavigatorState> _navigatorKey = GlobalKey<NavigatorState>();

  Route<dynamic> _onGenerateRoute(RouteSettings settings) {
    if (settings.name == _NestedDetailsPage.route) {
      return MaterialPageRoute<void>(
        settings: settings,
        builder: (_) => const _NestedDetailsPage(),
      );
    }
    return MaterialPageRoute<void>(
      settings: settings,
      builder: (_) => const _NestedHomePage(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 380,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Navigator(key: _navigatorKey, onGenerateRoute: _onGenerateRoute),
      ),
    );
  }
}

class _NestedHomePage extends StatelessWidget {
  const _NestedHomePage();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Вложенный Navigator'),
        automaticallyImplyLeading: false,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Этот Navigator живёт внутри карточки. Его маршруты не меняют '
              'основной экран приложения.',
            ),
            const SizedBox(height: 16),
            Card(
              child: ListTile(
                leading: const Icon(Icons.layers_outlined),
                title: const Text('Домашняя страница'),
                subtitle: const Text('Начальный маршрут /'),
              ),
            ),
            const SizedBox(height: 12),
            FilledButton.icon(
              onPressed: () =>
                  Navigator.of(context).pushNamed(_NestedDetailsPage.route),
              icon: const Icon(Icons.arrow_forward),
              label: const Text('Открыть детали'),
            ),
            const Spacer(),
            const Text(
              'Кнопка «Назад» на следующей странице завершит только '
              'вложенный маршрут.',
              style: TextStyle(color: Colors.black54, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}

class _NestedDetailsPage extends StatelessWidget {
  const _NestedDetailsPage();

  static const route = '/details';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Детали заказа')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    InfoRow('Заказ', 'WL-1042'),
                    InfoRow('Статус', 'В сборке'),
                    InfoRow('Доставка', 'Завтра, 12:00–16:00'),
                    InfoRow('Сумма', '10 170 ₽'),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            FilledButton.tonalIcon(
              onPressed: () => Navigator.of(context).pop(),
              icon: const Icon(Icons.arrow_back),
              label: const Text('Вернуться на домашнюю'),
            ),
            const Spacer(),
            const Text(
              'Navigator.of(context) находит ближайший Navigator — '
              'этот вложенный.',
              style: TextStyle(color: Colors.black54, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}

// 50 -------------------------------------------------------------------------

class _BankDemoLauncher extends StatelessWidget {
  const _BankDemoLauncher();

  @override
  Widget build(BuildContext context) {
    return _DemoLauncher(
      icon: Icons.account_balance_wallet_outlined,
      text:
          'Компактный экран банка: градиентный AppBar со счётчиком, '
          'карусель карт, быстрые действия и операции со свайпом и отменой.',
      label: 'Открыть экран банка',
      onPressed: () => Navigator.of(context)
          .push(MaterialPageRoute<void>(builder: (_) => const _BankScreen())),
    );
  }
}

class _BankScreen extends StatefulWidget {
  const _BankScreen();

  @override
  State<_BankScreen> createState() => _BankScreenState();
}

class _BankScreenState extends State<_BankScreen> {
  final List<_BankTransaction> _transactions = [
    const _BankTransaction(
      id: 'tx-1',
      title: 'Пятёрочка',
      subtitle: 'Сегодня · 18:42',
      amount: -1284.50,
      icon: Icons.shopping_basket_outlined,
    ),
    const _BankTransaction(
      id: 'tx-2',
      title: 'Зарплата',
      subtitle: 'Сегодня · 09:00',
      amount: 84500,
      icon: Icons.account_balance_wallet_outlined,
    ),
    const _BankTransaction(
      id: 'tx-3',
      title: 'Яндекс Go',
      subtitle: 'Вчера · 21:15',
      amount: -349,
      icon: Icons.local_taxi_outlined,
    ),
    const _BankTransaction(
      id: 'tx-4',
      title: 'Перевод от Ольги',
      subtitle: 'Вчера · 14:08',
      amount: 2500,
      icon: Icons.swap_horiz,
    ),
  ];

  void _dismiss(_BankTransaction item) {
    final index = _transactions.indexOf(item);
    if (index == -1) return;
    setState(() => _transactions.removeAt(index));
    final messenger = ScaffoldMessenger.of(context)..hideCurrentSnackBar();
    messenger.showSnackBar(
      SnackBar(
        content: Text('«${item.title}» скрыто'),
        action: SnackBarAction(
          label: 'Вернуть',
          onPressed: () {
            if (!mounted || _transactions.contains(item)) return;
            final restoreAt = index < _transactions.length
                ? index
                : _transactions.length;
            setState(() => _transactions.insert(restoreAt, item));
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final titleStyle = Theme.of(context).textTheme.titleMedium
        ?.copyWith(fontWeight: FontWeight.w700);
    return Scaffold(
      appBar: const _BankAppBar(),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(0, 16, 0, 24),
        children: [
          const _CardsCarousel(),
          const SizedBox(height: 20),
          const _QuickActions(),
          const SizedBox(height: 24),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Text('Последние операции', style: titleStyle),
                const Spacer(),
                TextButton(
                  onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Показаны все операции'),
                      duration: Duration(seconds: 1),
                    ),
                  ),
                  child: const Text('Все'),
                ),
              ],
            ),
          ),
          if (_transactions.isEmpty)
            const Padding(
              padding: EdgeInsets.all(32),
              child: Center(
                child: Text(
                  'Все операции скрыты. Отмените действие в SnackBar.',
                ),
              ),
            )
          else
            for (final item in _transactions)
              _DismissibleTransaction(
                item: item,
                onDismissed: () => _dismiss(item),
              ),
        ],
      ),
    );
  }
}

class _BankAppBar extends StatelessWidget implements PreferredSizeWidget {
  const _BankAppBar();

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight + 8);

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return AppBar(
      toolbarHeight: kToolbarHeight + 8,
      backgroundColor: Colors.transparent,
      foregroundColor: Colors.white,
      elevation: 0,
      titleSpacing: 16,
      flexibleSpace: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [scheme.primary, const Color(0xFF7C4DFF)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
      ),
      title: const _BankTitle(),
      actions: const [_BankNotificationAction(), SizedBox(width: 4)],
    );
  }
}

class _BankTitle extends StatelessWidget {
  const _BankTitle();

  @override
  Widget build(BuildContext context) {
    return const Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        CircleAvatar(
          radius: 18,
          backgroundColor: Color(0x33FFFFFF),
          child: Text(
            'АК',
            style: TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        SizedBox(width: 10),
        Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Добрый день',
              style: TextStyle(fontSize: 11, color: Colors.white70),
            ),
            Text(
              'Анна Смирнова',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ],
    );
  }
}

class _BankNotificationAction extends StatelessWidget {
  const _BankNotificationAction();

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: 'Уведомления',
      onPressed: () => ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Новых уведомлений: 3'))),
      icon: const Badge(
        label: Text('3'),
        child: Icon(Icons.notifications_outlined),
      ),
    );
  }
}

class _BankCardData {
  const _BankCardData({
    required this.label,
    required this.amount,
    required this.last4,
    required this.kind,
    required this.colors,
  });

  final String label;
  final String amount;
  final String last4;
  final String kind;
  final List<Color> colors;
}

class _CardsCarousel extends StatefulWidget {
  const _CardsCarousel();

  @override
  State<_CardsCarousel> createState() => _CardsCarouselState();
}

class _CardsCarouselState extends State<_CardsCarousel> {
  static const _cards = [
    _BankCardData(
      label: 'Основная',
      amount: '124 560 ₽',
      last4: '4821',
      kind: 'Дебетовая',
      colors: [Color(0xFF1A237E), Color(0xFF3949AB)],
    ),
    _BankCardData(
      label: 'Зарплатная',
      amount: '56 900 ₽',
      last4: '7710',
      kind: 'Дебетовая',
      colors: [Color(0xFF004D40), Color(0xFF00897B)],
    ),
    _BankCardData(
      label: 'Копилка',
      amount: '18 240 ₽',
      last4: '3305',
      kind: 'Накопительная',
      colors: [Color(0xFF4A148C), Color(0xFF8E24AA)],
    ),
  ];

  final PageController _controller = PageController(viewportFraction: 0.9);
  int _page = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return SizedBox(
      height: 210,
      child: Column(
        children: [
          Expanded(
            child: PageView.builder(
              controller: _controller,
              itemCount: _cards.length,
              onPageChanged: (value) => setState(() => _page = value),
              itemBuilder: (context, index) => Padding(
                padding: const EdgeInsets.symmetric(horizontal: 5),
                child: _BankCard(data: _cards[index]),
              ),
            ),
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              for (var i = 0; i < _cards.length; i++)
                AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  width: i == _page ? 18 : 6,
                  height: 6,
                  margin: const EdgeInsets.symmetric(horizontal: 3),
                  decoration: BoxDecoration(
                    color: i == _page ? scheme.primary : scheme.outlineVariant,
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _BankCard extends StatelessWidget {
  const _BankCard({required this.data});

  final _BankCardData data;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(22),
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: data.colors,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _BankCardHeader(label: data.label),
            const Spacer(),
            _BankCardBalance(amount: data.amount),
            const Spacer(),
            _BankCardFooter(last4: data.last4, kind: data.kind),
          ],
        ),
      ),
    );
  }
}

class _BankCardHeader extends StatelessWidget {
  const _BankCardHeader({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            label,
            style: const TextStyle(color: Colors.white70, fontSize: 13),
          ),
        ),
        const Icon(Icons.contactless_outlined, color: Colors.white70, size: 22),
      ],
    );
  }
}

class _BankCardBalance extends StatelessWidget {
  const _BankCardBalance({required this.amount});

  final String amount;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Баланс',
          style: TextStyle(color: Colors.white70, fontSize: 12),
        ),
        const SizedBox(height: 2),
        Text(
          amount,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}

class _BankCardFooter extends StatelessWidget {
  const _BankCardFooter({required this.last4, required this.kind});

  final String last4;
  final String kind;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          '•••• $last4',
          style: const TextStyle(color: Colors.white70, letterSpacing: 1.2),
        ),
        const Spacer(),
        Text(
          kind.toUpperCase(),
          style: const TextStyle(
            color: Colors.white,
            fontSize: 11,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.5,
          ),
        ),
      ],
    );
  }
}

class _QuickActions extends StatelessWidget {
  const _QuickActions();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _QuickAction(icon: Icons.swap_horiz, label: 'Перевод'),
          _QuickAction(icon: Icons.receipt_long_outlined, label: 'Оплатить'),
          _QuickAction(icon: Icons.savings_outlined, label: 'Копилка'),
          _QuickAction(icon: Icons.grid_view_rounded, label: 'Ещё'),
        ],
      ),
    );
  }
}

class _QuickAction extends StatelessWidget {
  const _QuickAction({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Material(
          color: scheme.primaryContainer,
          shape: const CircleBorder(),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: () => ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('$label: демо-действие'),
                duration: const Duration(seconds: 1),
              ),
            ),
            child: SizedBox(
              width: 54,
              height: 54,
              child: Icon(icon, color: scheme.onPrimaryContainer, size: 24),
            ),
          ),
        ),
        const SizedBox(height: 6),
        Text(label, style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}

class _BankTransaction {
  const _BankTransaction({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.amount,
    required this.icon,
  });

  final String id;
  final String title;
  final String subtitle;
  final double amount;
  final IconData icon;
}

class _DismissibleTransaction extends StatelessWidget {
  const _DismissibleTransaction({
    required this.item,
    required this.onDismissed,
  });

  final _BankTransaction item;
  final VoidCallback onDismissed;

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: ValueKey(item.id),
      direction: DismissDirection.endToStart,
      onDismissed: (_) => onDismissed(),
      background: Container(
        color: Colors.red.shade400,
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 24),
        child: const Icon(Icons.delete_outline, color: Colors.white),
      ),
      child: _TransactionTile(item: item),
    );
  }
}

class _TransactionTile extends StatelessWidget {
  const _TransactionTile({required this.item});

  final _BankTransaction item;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final income = item.amount > 0;
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
      leading: CircleAvatar(
        backgroundColor: scheme.primaryContainer,
        foregroundColor: scheme.onPrimaryContainer,
        child: Icon(item.icon, size: 20),
      ),
      title: Text(item.title),
      subtitle: Text(item.subtitle),
      trailing: Text(
        _signedMoney(item.amount),
        style: TextStyle(
          fontWeight: FontWeight.w600,
          color: income ? Colors.green.shade700 : null,
        ),
      ),
    );
  }
}

String _signedMoney(double value) {
  final sign = value >= 0 ? '+' : '−';
  final parts = value.abs().toStringAsFixed(2).split('.');
  final digits = parts[0];
  final buffer = StringBuffer();
  for (var i = 0; i < digits.length; i++) {
    if (i > 0 && (digits.length - i) % 3 == 0) buffer.write(' ');
    buffer.write(digits[i]);
  }
  return '$sign${buffer.toString()},${parts[1]} ₽';
}
