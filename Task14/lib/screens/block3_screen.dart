import 'package:material_ui/material_ui.dart';

import '../widgets/lab_widgets.dart';

typedef _Purchase = ({int id, String name, String note});
typedef _Contact = ({String initials, String name, String phone, Color color});
typedef _Chat = ({
  String initials,
  String name,
  String message,
  String time,
  int unread,
  Color color,
});

class Block3Screen extends StatelessWidget {
  const Block3Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Тема 3 · Списки и сетки')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          _ThemeHeader(),
          SectionCard(
            title: '21. Каталог интернет-магазина 2х2',
            subtitle:
                'GridView.builder с двумя колонками и фиксированной высотой',
            child: _Demo21(),
          ),
          SectionCard(
            title: '22. Список контактов с разделителями',
            subtitle: 'ListView.separated с Divider между строками',
            child: _Demo22(),
          ),
          SectionCard(
            title: '23. Горизонтальная карусель карточек',
            subtitle: 'ListView.builder со scrollDirection: Axis.horizontal',
            child: _Demo23(),
          ),
          SectionCard(
            title: '24. Список с удалением свайпом',
            subtitle: 'Dismissible: смахните покупку влево, чтобы удалить',
            child: _Demo24(),
          ),
          SectionCard(
            title: '25. Автоматическая прокрутка к началу',
            subtitle: 'ScrollController и animateTo(0) по нажатию на кнопку',
            child: _Demo25(),
          ),
          SectionCard(
            title: '26. Список с индикатором обновления',
            subtitle: 'RefreshIndicator: потяните список вниз',
            child: _Demo26(),
          ),
          SectionCard(
            title: '27. Сетка адаптивной ширины',
            subtitle: 'SliverGridDelegateWithMaxCrossAxisExtent',
            child: _Demo27(),
          ),
          SectionCard(
            title: '28. Плитка настройки с раскрытием',
            subtitle: 'ExpansionTile внутри Card, без вложенного скролла',
            child: _Demo28(),
          ),
          SectionCard(
            title: '29. Список чатов с непрочитанными',
            subtitle: 'ListTile с трейлингом из времени и бейджа',
            child: _Demo29(),
          ),
          SectionCard(
            title: '30. Шапка со сжатием при скролле',
            subtitle: 'SliverAppBar внутри CustomScrollView',
            child: _Demo30(),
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
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Тема 3 · ListView, GridView, ScrollView',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 6),
            Text(
              'SingleChildScrollView рендерит всё сразу, ListView.builder и '
              'GridView.builder виртуализируют элементы. Для длинных лент это '
              'экономит память; для форм достаточно SingleChildScrollView.',
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: const [
                _Tag('SingleChildScrollView + клавиатура'),
                _Tag('10 000 строк'),
                _Tag('GridView 3×3'),
                _Tag('Горизонтальные Stories'),
                _Tag('Пагинация 90%'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _Tag extends StatelessWidget {
  const _Tag(this.label);

  final String label;

  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text(label, style: const TextStyle(fontSize: 11)),
      visualDensity: VisualDensity.compact,
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
      labelPadding: const EdgeInsets.symmetric(horizontal: 6),
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
    );
  }
}

class _Demo21 extends StatelessWidget {
  const _Demo21();

  static const List<({String name, String price, IconData icon, Color color})>
  _items = [
    (
      name: 'Наушники',
      price: '4 990 ₽',
      icon: Icons.headphones,
      color: Color(0xFF3949AB),
    ),
    (
      name: 'Смарт-часы',
      price: '9 450 ₽',
      icon: Icons.watch,
      color: Color(0xFF00897B),
    ),
    (
      name: 'Колонка',
      price: '3 290 ₽',
      icon: Icons.speaker,
      color: Color(0xFFEF6C00),
    ),
    (
      name: 'Клавиатура',
      price: '2 750 ₽',
      icon: Icons.keyboard,
      color: Color(0xFF8E24AA),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 330,
      child: GridView.builder(
        padding: EdgeInsets.zero,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 8,
          crossAxisSpacing: 8,
          childAspectRatio: 0.95,
        ),
        itemCount: _items.length,
        itemBuilder: (context, index) {
          final item = _items[index];
          return Card(
            margin: EdgeInsets.zero,
            clipBehavior: Clip.antiAlias,
            child: Ink(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [item.color, item.color.withValues(alpha: 0.72)],
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(item.icon, color: Colors.white, size: 30),
                    const Spacer(),
                    Text(
                      item.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      item.price,
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.9),
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _Demo22 extends StatelessWidget {
  const _Demo22();

  static const List<_Contact> _contacts = [
    (
      initials: 'АИ',
      name: 'Анна Иванова',
      phone: '+7 900 111-22-33',
      color: Color(0xFF3949AB),
    ),
    (
      initials: 'ПС',
      name: 'Пётр Смирнов',
      phone: '+7 900 222-33-44',
      color: Color(0xFF00897B),
    ),
    (
      initials: 'ЕК',
      name: 'Елена Кузнецова',
      phone: '+7 900 333-44-55',
      color: Color(0xFFEF6C00),
    ),
    (
      initials: 'ДМ',
      name: 'Дмитрий Морозов',
      phone: '+7 900 444-55-66',
      color: Color(0xFF8E24AA),
    ),
    (
      initials: 'ОС',
      name: 'Ольга Соколова',
      phone: '+7 900 555-66-77',
      color: Color(0xFF00838F),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      child: ListView.separated(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: _contacts.length,
        separatorBuilder: (context, index) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final contact = _contacts[index];
          return ListTile(
            leading: CircleAvatar(
              backgroundColor: contact.color.withValues(alpha: 0.15),
              child: Text(
                contact.initials,
                style: TextStyle(
                  color: contact.color,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            title: Text(contact.name),
            subtitle: Text(contact.phone),
            trailing: const Icon(Icons.chevron_right),
          );
        },
      ),
    );
  }
}

class _Demo23 extends StatelessWidget {
  const _Demo23();

  static const List<({String title, String text, Color from, Color to})>
  _promos = [
    (
      title: 'Скидка 20%',
      text: 'На всё до воскресенья',
      from: Color(0xFF6A11CB),
      to: Color(0xFF2575FC),
    ),
    (
      title: 'Новая коллекция',
      text: 'Летние образы уже в наличии',
      from: Color(0xFF11998E),
      to: Color(0xFF38EF7D),
    ),
    (
      title: 'Бесплатная доставка',
      text: 'При заказе от 3 000 ₽',
      from: Color(0xFFF7971E),
      to: Color(0xFFFFD200),
    ),
    (
      title: 'Кэшбэк 10%',
      text: 'Баллами на следующую покупку',
      from: Color(0xFFDA22FF),
      to: Color(0xFF9733EE),
    ),
    (
      title: 'Хиты недели',
      text: 'Выбор покупателей в каталоге',
      from: Color(0xFFEE0979),
      to: Color(0xFFFF6A00),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 150,
      child: ListView.builder(
        padding: EdgeInsets.zero,
        scrollDirection: Axis.horizontal,
        itemCount: _promos.length,
        itemBuilder: (context, index) {
          final promo = _promos[index];
          return SizedBox(
            width: 200,
            child: Card(
              margin: const EdgeInsets.only(right: 8),
              clipBehavior: Clip.antiAlias,
              child: Ink(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [promo.from, promo.to],
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        promo.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                          fontSize: 15,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        promo.text,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.9),
                          fontSize: 12,
                        ),
                      ),
                      const Spacer(),
                      Row(
                        children: [
                          Text(
                            'Смотреть',
                            style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.95),
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(width: 4),
                          const Icon(
                            Icons.arrow_forward,
                            size: 14,
                            color: Colors.white,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _Demo24 extends StatefulWidget {
  const _Demo24();

  @override
  State<_Demo24> createState() => _Demo24State();
}

class _Demo24State extends State<_Demo24> {
  static const List<_Purchase> _initial = [
    (id: 1, name: 'Молоко', note: '2 л · 120 ₽'),
    (id: 2, name: 'Хлеб', note: 'Бородинский · 65 ₽'),
    (id: 3, name: 'Кофе', note: 'Зёрна · 890 ₽'),
    (id: 4, name: 'Яблоки', note: '1 кг · 140 ₽'),
  ];

  List<_Purchase> _items = List.of(_initial);

  void _remove(_Purchase item) {
    setState(() => _items.removeWhere((purchase) => purchase.id == item.id));
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('Удалено: ${item.name}'),
          duration: const Duration(seconds: 2),
        ),
      );
  }

  void _reset() {
    setState(() => _items = List.of(_initial));
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      child: _items.isEmpty
          ? Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  const Icon(Icons.shopping_basket_outlined, size: 32),
                  const SizedBox(height: 8),
                  const Text('Список пуст'),
                  const SizedBox(height: 8),
                  OutlinedButton.icon(
                    onPressed: _reset,
                    icon: const Icon(Icons.refresh),
                    label: const Text('Восстановить список'),
                  ),
                ],
              ),
            )
          : Column(
              children: [
                for (final item in _items)
                  Dismissible(
                    key: ValueKey(item.id),
                    direction: DismissDirection.endToStart,
                    onDismissed: (direction) => _remove(item),
                    background: Container(
                      alignment: Alignment.centerRight,
                      padding: const EdgeInsets.only(right: 20),
                      color: Colors.red,
                      child: const Icon(
                        Icons.delete_outline,
                        color: Colors.white,
                      ),
                    ),
                    child: ListTile(
                      leading: CircleAvatar(
                        radius: 16,
                        child: Text(
                          '${item.id}',
                          style: const TextStyle(fontSize: 12),
                        ),
                      ),
                      title: Text(item.name),
                      subtitle: Text(item.note),
                      trailing: const Icon(Icons.drag_handle),
                    ),
                  ),
              ],
            ),
    );
  }
}

class _Demo25 extends StatefulWidget {
  const _Demo25();

  @override
  State<_Demo25> createState() => _Demo25State();
}

class _Demo25State extends State<_Demo25> {
  final ScrollController _controller = ScrollController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      child: SizedBox(
        height: 230,
        child: Stack(
          children: [
            ListView.builder(
              controller: _controller,
              padding: const EdgeInsets.only(bottom: 64),
              itemCount: 30,
              itemBuilder: (context, index) {
                return ListTile(
                  dense: true,
                  leading: CircleAvatar(
                    radius: 14,
                    child: Text(
                      '${index + 1}',
                      style: const TextStyle(fontSize: 11),
                    ),
                  ),
                  title: Text('Строка ${index + 1}'),
                  subtitle: const Text('Элемент длинного списка'),
                );
              },
            ),
            Positioned(
              right: 12,
              bottom: 12,
              child: FloatingActionButton.small(
                heroTag: null,
                onPressed: () {
                  if (_controller.hasClients) {
                    _controller.animateTo(
                      0,
                      duration: const Duration(milliseconds: 400),
                      curve: Curves.easeOut,
                    );
                  }
                },
                child: const Icon(Icons.arrow_upward),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Demo26 extends StatefulWidget {
  const _Demo26();

  @override
  State<_Demo26> createState() => _Demo26State();
}

class _Demo26State extends State<_Demo26> {
  int _count = 0;

  Future<void> _refresh() async {
    await Future<void>.delayed(const Duration(milliseconds: 600));
    if (!mounted) {
      return;
    }
    setState(() => _count++);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Обновлено: $_count раз'),
        const SizedBox(height: 8),
        SizedBox(
          height: 230,
          child: RefreshIndicator(
            onRefresh: _refresh,
            child: ListView.builder(
              physics: const AlwaysScrollableScrollPhysics(),
              shrinkWrap: true,
              itemCount: 8,
              itemBuilder: (context, index) {
                return ListTile(
                  dense: true,
                  leading: Icon(
                    Icons.article_outlined,
                    color: Colors.indigo.withValues(alpha: 0.8),
                  ),
                  title: Text('Новость ${index + 1}'),
                  subtitle: const Text('Потяните вниз, чтобы обновить'),
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}

class _Demo27 extends StatelessWidget {
  const _Demo27();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 260,
          child: GridView.builder(
            padding: EdgeInsets.zero,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
              maxCrossAxisExtent: 120,
              mainAxisSpacing: 8,
              crossAxisSpacing: 8,
              childAspectRatio: 1,
            ),
            itemCount: 8,
            itemBuilder: (context, index) {
              final color = Colors.primaries[index % Colors.primaries.length];
              return Container(
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: color.withValues(alpha: 0.35)),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.widgets_outlined, color: color, size: 24),
                    const SizedBox(height: 2),
                    Text(
                      '${index + 1}',
                      style: TextStyle(
                        color: color,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
        const DemoCaption('Число колонок меняется от ширины экрана.'),
      ],
    );
  }
}

class _Demo28 extends StatelessWidget {
  const _Demo28();

  static const List<({String question, String answer})> _faq = [
    (
      question: 'Как изменить пароль?',
      answer:
          'Откройте раздел «Безопасность», выберите «Пароль» и подтвердите '
          'изменение кодом из письма.',
    ),
    (
      question: 'Где посмотреть историю заказов?',
      answer:
          'История доступна в профиле, вкладка «Заказы». Там же можно повторить '
          'покупку или оформить возврат.',
    ),
    (
      question: 'Как включить уведомления?',
      answer:
          'В настройках телефона разрешите уведомления для приложения, затем '
          'включите нужные категории в разделе «Уведомления».',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          for (final item in _faq)
            ExpansionTile(
              title: Text(item.question, style: const TextStyle(fontSize: 14)),
              childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              expandedCrossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.answer, style: Theme.of(context).textTheme.bodySmall),
              ],
            ),
        ],
      ),
    );
  }
}

class _Demo29 extends StatelessWidget {
  const _Demo29();

  static const List<_Chat> _chats = [
    (
      initials: 'АИ',
      name: 'Анна Иванова',
      message: 'Отправила документы, посмотри, пожалуйста',
      time: '12:40',
      unread: 2,
      color: Color(0xFF3949AB),
    ),
    (
      initials: 'ПС',
      name: 'Пётр Смирнов',
      message: 'Созвонимся завтра в 10:00?',
      time: '11:05',
      unread: 5,
      color: Color(0xFF00897B),
    ),
    (
      initials: 'ЕК',
      name: 'Елена Кузнецова',
      message: 'Спасибо за помощь!',
      time: 'Вчера',
      unread: 1,
      color: Color(0xFFEF6C00),
    ),
    (
      initials: 'ДМ',
      name: 'Дмитрий Морозов',
      message: 'Прикрепил ссылку на макет и комментарии к нему',
      time: 'Пн',
      unread: 12,
      color: Color(0xFF8E24AA),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      child: Column(
        children: [
          for (var i = 0; i < _chats.length; i++) ...[
            ListTile(
              leading: CircleAvatar(
                backgroundColor: _chats[i].color.withValues(alpha: 0.15),
                child: Text(
                  _chats[i].initials,
                  style: TextStyle(
                    color: _chats[i].color,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              title: Text(
                _chats[i].name,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              subtitle: Text(
                _chats[i].message,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              trailing: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    _chats[i].time,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  const SizedBox(height: 4),
                  CircleAvatar(
                    radius: 10,
                    backgroundColor: Colors.green,
                    child: Text(
                      '${_chats[i].unread}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 9,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            if (i != _chats.length - 1) const Divider(height: 1),
          ],
        ],
      ),
    );
  }
}

class _Demo30 extends StatelessWidget {
  const _Demo30();

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      child: SizedBox(
        height: 320,
        child: CustomScrollView(
          slivers: [
            SliverAppBar(
              pinned: true,
              primary: false,
              automaticallyImplyLeading: false,
              expandedHeight: 160,
              flexibleSpace: FlexibleSpaceBar(
                title: const Text('Профиль'),
                background: Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Color(0xFF1A237E), Color(0xFF42A5F5)],
                    ),
                  ),
                  child: const Center(
                    child: Icon(
                      Icons.person_outline,
                      size: 64,
                      color: Colors.white70,
                    ),
                  ),
                ),
              ),
            ),
            SliverList(
              delegate: SliverChildBuilderDelegate((context, index) {
                return ListTile(
                  leading: CircleAvatar(
                    radius: 14,
                    child: Text(
                      '${index + 1}',
                      style: const TextStyle(fontSize: 11),
                    ),
                  ),
                  title: Text('Настройка ${index + 1}'),
                  subtitle: const Text('Описание пункта'),
                  trailing: const Icon(Icons.chevron_right),
                );
              }, childCount: 8),
            ),
          ],
        ),
      ),
    );
  }
}
