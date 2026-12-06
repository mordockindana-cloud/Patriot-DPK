import 'dart:math' as math;

import 'package:flutter/services.dart' show FilteringTextInputFormatter;
import 'package:material_ui/material_ui.dart';

import '../widgets/lab_widgets.dart';

class Block5Screen extends StatelessWidget {
  const Block5Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Тема 5 · Формы и валидация')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          _ThemeHeader(),
          SectionCard(
            title: '41. Экран регистрации с валидацией',
            subtitle: 'Form, TextFormField, FormField<bool> и общий validate()',
            child: _Demo41(),
          ),
          SectionCard(
            title: '42. Выбор способа оплаты',
            subtitle:
                'RadioGroup и RadioListTile для взаимоисключающего выбора',
            child: _Demo42(),
          ),
          SectionCard(
            title: '43. Поле ввода пин-кода',
            subtitle: 'Четыре поля, FocusNode и автопереход между ячейками',
            child: _Demo43(),
          ),
          SectionCard(
            title: '44. Форма отзыва с рейтингом',
            subtitle: 'Звёздный рейтинг, многострочный отзыв и проверка текста',
            child: _Demo44(),
          ),
          SectionCard(
            title: '45. Поле поиска с очисткой',
            subtitle:
                'suffixIcon очищает запрос, onChanged перестраивает экран',
            child: _Demo45(),
          ),
          SectionCard(
            title: '46. Калькулятор кредита',
            subtitle: 'Два Slider и аннуитетный платёж по формуле',
            child: _Demo46(),
          ),
          SectionCard(
            title: '47. Выбор даты через календарь',
            subtitle: 'showDatePicker и ручной формат dd.MM.yyyy',
            child: _Demo47(),
          ),
          SectionCard(
            title: '48. Оформление заказа с проверкой',
            subtitle: 'Кнопка активируется только после заполнения всех полей',
            child: _Demo48(),
          ),
          SectionCard(
            title: '49. Форма обратной связи',
            subtitle: 'DropdownButtonFormField, e-mail и SwitchListTile',
            child: _Demo49(),
          ),
          SectionCard(
            title: '50. Экран корзины маркетплейса',
            subtitle: 'Dismissible, количество, промокод и итоговый счёт',
            child: _Demo50(),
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
              'Тема 5 · TextFormField, Form и валидация',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 6),
            const Text(
              'Form + GlobalKey<FormState> проверяет все TextFormField одним '
              'вызовом validate(). Валидатор возвращает строку ошибки или null. '
              'Switch, Checkbox и Dropdown хранят выбор в состоянии родителя.',
            ),
            const SizedBox(height: 10),
            const Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                Chip(
                  label: Text('Пароль ≥ 8 + цифра'),
                  visualDensity: VisualDensity.compact,
                ),
                Chip(
                  label: Text('InputDecoration'),
                  visualDensity: VisualDensity.compact,
                ),
                Chip(
                  label: Text('SwitchListTile'),
                  visualDensity: VisualDensity.compact,
                ),
                Chip(
                  label: Text('DropdownMenu'),
                  visualDensity: VisualDensity.compact,
                ),
                Chip(
                  label: Text('digitsOnly'),
                  visualDensity: VisualDensity.compact,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

InputDecoration _decoration(String label, {String? hint}) {
  return InputDecoration(
    labelText: label,
    hintText: hint,
    isDense: true,
    border: const OutlineInputBorder(),
  );
}

void _snack(BuildContext context, String text) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(text)));
}

String _money(num value) {
  final raw = value.toStringAsFixed(0);
  final buffer = StringBuffer();
  for (var i = 0; i < raw.length; i++) {
    if (i > 0 && (raw.length - i) % 3 == 0) buffer.write(' ');
    buffer.write(raw[i]);
  }
  return '${buffer.toString()} ₽';
}

String _formatDate(DateTime date) {
  final day = date.day.toString().padLeft(2, '0');
  final month = date.month.toString().padLeft(2, '0');
  return '$day.$month.${date.year}';
}

class _Demo41 extends StatefulWidget {
  const _Demo41();

  @override
  State<_Demo41> createState() => _Demo41State();
}

class _Demo41State extends State<_Demo41> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  final _confirmCtrl = TextEditingController();
  bool _agreed = false;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _phoneCtrl.dispose();
    _passCtrl.dispose();
    _confirmCtrl.dispose();
    super.dispose();
  }

  String? _validateName(String? value) {
    if (value == null || value.trim().isEmpty) return 'Введите ФИО';
    return null;
  }

  String? _validatePhone(String? value) {
    final digits = (value ?? '').replaceAll(RegExp(r'\D'), '');
    if (digits.length < 10) return 'Введите минимум 10 цифр';
    return null;
  }

  String? _validatePassword(String? value) {
    final text = value ?? '';
    if (text.length < 8) return 'Минимум 8 символов';
    if (!RegExp(r'\d').hasMatch(text)) return 'Добавьте хотя бы одну цифру';
    return null;
  }

  String? _validateConfirm(String? value) {
    if (value != _passCtrl.text) return 'Пароли не совпадают';
    return null;
  }

  void _submit() {
    if (_formKey.currentState?.validate() ?? false) {
      _snack(context, 'Регистрация успешна (демо)');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextFormField(
            controller: _nameCtrl,
            textInputAction: TextInputAction.next,
            decoration: _decoration('ФИО'),
            validator: _validateName,
          ),
          const SizedBox(height: 10),
          TextFormField(
            controller: _phoneCtrl,
            keyboardType: TextInputType.phone,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            decoration: _decoration('Телефон', hint: '10 цифр'),
            validator: _validatePhone,
          ),
          const SizedBox(height: 10),
          TextFormField(
            controller: _passCtrl,
            obscureText: true,
            decoration: _decoration(
              'Пароль',
              hint: 'Минимум 8 символов и цифра',
            ),
            validator: _validatePassword,
          ),
          const SizedBox(height: 10),
          TextFormField(
            controller: _confirmCtrl,
            obscureText: true,
            decoration: _decoration('Повторите пароль'),
            validator: _validateConfirm,
          ),
          FormField<bool>(
            initialValue: _agreed,
            validator: (value) => value == true ? null : 'Подтвердите согласие',
            builder: (state) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CheckboxListTile(
                    value: _agreed,
                    onChanged: (value) {
                      final checked = value ?? false;
                      setState(() => _agreed = checked);
                      state.didChange(checked);
                    },
                    title: const Text(
                      'Согласен с условиями',
                      style: TextStyle(fontSize: 13),
                    ),
                    dense: true,
                    contentPadding: EdgeInsets.zero,
                    controlAffinity: ListTileControlAffinity.leading,
                  ),
                  if (state.hasError)
                    Padding(
                      padding: const EdgeInsets.only(left: 4, bottom: 4),
                      child: Text(
                        state.errorText!,
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.error,
                          fontSize: 12,
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
          const SizedBox(height: 8),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: _submit,
              child: const Text('Зарегистрироваться'),
            ),
          ),
          const DemoCaption(
            'validate() подсвечивает все ошибки сразу, а SnackBar '
            'появляется только после успешной проверки.',
          ),
        ],
      ),
    );
  }
}

class _Demo42 extends StatefulWidget {
  const _Demo42();

  @override
  State<_Demo42> createState() => _Demo42State();
}

class _Demo42State extends State<_Demo42> {
  static const _options = <String, String>{
    'card': 'Банковская карта',
    'sbp': 'СБП',
    'cash': 'Наличные',
  };

  String _method = 'card';

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Card(
          margin: EdgeInsets.zero,
          child: RadioGroup<String>(
            groupValue: _method,
            onChanged: (value) {
              if (value != null) setState(() => _method = value);
            },
            child: Column(
              children: [
                for (final option in _options.entries)
                  RadioListTile<String>(
                    value: option.key,
                    title: Text(option.value),
                    dense: true,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 8),
                  ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Выбрано: ${_options[_method]}',
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        const DemoCaption(
          'RadioGroup хранит выбранный вариант, RadioListTile только '
          'отображает его и сообщает о нажатии.',
        ),
      ],
    );
  }
}

class _Demo43 extends StatefulWidget {
  const _Demo43();

  @override
  State<_Demo43> createState() => _Demo43State();
}

class _Demo43State extends State<_Demo43> {
  final _controllers = List.generate(4, (_) => TextEditingController());
  final _focusNodes = List.generate(4, (_) => FocusNode());

  @override
  void dispose() {
    for (final controller in _controllers) {
      controller.dispose();
    }
    for (final node in _focusNodes) {
      node.dispose();
    }
    super.dispose();
  }

  void _onChanged(int index, String value) {
    if (value.isNotEmpty && index < 3) {
      _focusNodes[index + 1].requestFocus();
    } else if (value.isEmpty && index > 0) {
      _focusNodes[index - 1].requestFocus();
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final filled = _controllers.every(
      (controller) => controller.text.isNotEmpty,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            for (var i = 0; i < 4; i++) ...[
              if (i > 0) const SizedBox(width: 8),
              Expanded(
                child: TextField(
                  controller: _controllers[i],
                  focusNode: _focusNodes[i],
                  textAlign: TextAlign.center,
                  maxLength: 1,
                  obscureText: true,
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  decoration: const InputDecoration(
                    counterText: '',
                    isDense: true,
                    border: OutlineInputBorder(),
                  ),
                  onChanged: (value) => _onChanged(i, value),
                ),
              ),
            ],
          ],
        ),
        const SizedBox(height: 8),
        if (filled)
          const Text(
            'PIN собран',
            style: TextStyle(color: Colors.green, fontWeight: FontWeight.w600),
          )
        else
          const Text(
            'Введите 4 цифры',
            style: TextStyle(color: Colors.black54),
          ),
        const DemoCaption(
          'После ввода цифры фокус переходит вперёд, при очистке — назад.',
        ),
      ],
    );
  }
}

class _Demo44 extends StatefulWidget {
  const _Demo44();

  @override
  State<_Demo44> createState() => _Demo44State();
}

class _Demo44State extends State<_Demo44> {
  final _formKey = GlobalKey<FormState>();
  final _reviewCtrl = TextEditingController();
  int _rating = 0;

  @override
  void dispose() {
    _reviewCtrl.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState?.validate() ?? false) {
      _snack(context, 'Отзыв отправлен: $_rating из 5');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Оценка: $_rating из 5'),
        Row(
          children: [
            for (var i = 1; i <= 5; i++)
              IconButton(
                onPressed: () => setState(() => _rating = i),
                tooltip: '$i',
                visualDensity: VisualDensity.compact,
                icon: Icon(
                  i <= _rating ? Icons.star : Icons.star_border,
                  color: Colors.amber,
                ),
              ),
          ],
        ),
        Form(
          key: _formKey,
          child: TextFormField(
            controller: _reviewCtrl,
            maxLines: 5,
            decoration: _decoration('Ваш отзыв'),
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Напишите отзыв';
              }
              return null;
            },
          ),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            OutlinedButton.icon(
              onPressed: () => _snack(context, 'Фото прикреплено (демо)'),
              icon: const Icon(Icons.photo_camera_outlined),
              label: const Text('Прикрепить фото'),
            ),
            FilledButton(onPressed: _submit, child: const Text('Отправить')),
          ],
        ),
        const DemoCaption(
          'Рейтинг хранится в int, а текст отзыва проверяется валидатором Form.',
        ),
      ],
    );
  }
}

class _Demo45 extends StatefulWidget {
  const _Demo45();

  @override
  State<_Demo45> createState() => _Demo45State();
}

class _Demo45State extends State<_Demo45> {
  final _searchCtrl = TextEditingController();

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final query = _searchCtrl.text;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          controller: _searchCtrl,
          onChanged: (_) => setState(() {}),
          decoration: InputDecoration(
            labelText: 'Поиск',
            hintText: 'Например, наушники',
            isDense: true,
            border: const OutlineInputBorder(),
            prefixIcon: const Icon(Icons.search),
            suffixIcon: query.isEmpty
                ? null
                : IconButton(
                    tooltip: 'Очистить',
                    onPressed: () {
                      _searchCtrl.clear();
                      setState(() {});
                    },
                    icon: const Icon(Icons.clear),
                  ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          query.isEmpty ? 'Введите запрос для поиска' : 'Запрос: $query',
          style: const TextStyle(fontWeight: FontWeight.w500),
        ),
        const DemoCaption(
          'Кнопка очистки появляется только при непустом тексте и сразу '
          'перестраивает список результатов.',
        ),
      ],
    );
  }
}

class _Demo46 extends StatefulWidget {
  const _Demo46();

  @override
  State<_Demo46> createState() => _Demo46State();
}

class _Demo46State extends State<_Demo46> {
  double _amount = 300000;
  double _term = 24;

  @override
  Widget build(BuildContext context) {
    const rate = 0.12 / 12;
    final monthly =
        _amount * rate / (1 - math.pow(1 + rate, -_term).toDouble());
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Сумма кредита: ${_money(_amount)}'),
        Slider(
          value: _amount,
          min: 50000,
          max: 1000000,
          divisions: 95,
          label: _money(_amount),
          onChanged: (value) => setState(() => _amount = value),
        ),
        Text('Срок: ${_term.round()} мес.'),
        Slider(
          value: _term,
          min: 6,
          max: 60,
          divisions: 54,
          label: '${_term.round()} мес.',
          onChanged: (value) => setState(() => _term = value),
        ),
        const SizedBox(height: 8),
        Card(
          margin: EdgeInsets.zero,
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [
                InfoRow('Сумма кредита', _money(_amount)),
                InfoRow('Срок', '${_term.round()} мес.'),
                const InfoRow('Ставка', '12% годовых'),
                const Divider(),
                InfoRow('Платёж в месяц', _money(monthly)),
              ],
            ),
          ),
        ),
        const DemoCaption(
          'Аннуитетный платёж: P = S·r / (1 − (1+r)^−n), где r = 12% / 12.',
        ),
      ],
    );
  }
}

class _Demo47 extends StatefulWidget {
  const _Demo47();

  @override
  State<_Demo47> createState() => _Demo47State();
}

class _Demo47State extends State<_Demo47> {
  final _dateCtrl = TextEditingController();
  DateTime? _date;

  @override
  void dispose() {
    _dateCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _date ?? DateTime(2000),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
      helpText: 'Выберите дату',
    );
    if (picked != null) {
      setState(() => _date = picked);
      _dateCtrl.text = _formatDate(picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          controller: _dateCtrl,
          readOnly: true,
          onTap: _pickDate,
          decoration: const InputDecoration(
            labelText: 'Дата',
            hintText: 'дд.мм.гггг',
            isDense: true,
            border: OutlineInputBorder(),
            suffixIcon: Icon(Icons.calendar_month_outlined),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          _date == null ? 'Дата не выбрана' : 'Выбрано: ${_formatDate(_date!)}',
          style: const TextStyle(fontWeight: FontWeight.w500),
        ),
        const DemoCaption(
          'showDatePicker возвращает DateTime?; формат dd.MM.yyyy собираем '
          'вручную через padLeft.',
        ),
      ],
    );
  }
}

class _Demo48 extends StatefulWidget {
  const _Demo48();

  @override
  State<_Demo48> createState() => _Demo48State();
}

class _Demo48State extends State<_Demo48> {
  final _addressCtrl = TextEditingController();
  String? _time;
  String? _payment;

  @override
  void dispose() {
    _addressCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final canOrder =
        _addressCtrl.text.trim().isNotEmpty &&
        _time != null &&
        _payment != null;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          controller: _addressCtrl,
          onChanged: (_) => setState(() {}),
          decoration: _decoration('Адрес доставки'),
        ),
        const SizedBox(height: 10),
        DropdownButtonFormField<String>(
          isExpanded: true,
          decoration: _decoration('Время доставки'),
          hint: const Text('Выберите интервал'),
          items: const [
            DropdownMenuItem(value: '10:00–14:00', child: Text('10:00–14:00')),
            DropdownMenuItem(value: '14:00–18:00', child: Text('14:00–18:00')),
          ],
          onChanged: (value) => setState(() => _time = value),
        ),
        const SizedBox(height: 10),
        DropdownButtonFormField<String>(
          isExpanded: true,
          decoration: _decoration('Способ оплаты'),
          hint: const Text('Выберите способ'),
          items: const [
            DropdownMenuItem(value: 'Карта', child: Text('Карта')),
            DropdownMenuItem(value: 'СБП', child: Text('СБП')),
            DropdownMenuItem(value: 'Наличные', child: Text('Наличные')),
          ],
          onChanged: (value) => setState(() => _payment = value),
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: double.infinity,
          child: FilledButton(
            onPressed: canOrder
                ? () => _snack(context, 'Заказ оформлен')
                : null,
            child: const Text('Оформить заказ'),
          ),
        ),
        const DemoCaption(
          'Кнопка disabled, пока адрес пуст или не выбраны время и оплата.',
        ),
      ],
    );
  }
}

class _Demo49 extends StatefulWidget {
  const _Demo49();

  @override
  State<_Demo49> createState() => _Demo49State();
}

class _Demo49State extends State<_Demo49> {
  final _formKey = GlobalKey<FormState>();
  final _emailCtrl = TextEditingController();
  String? _category;
  bool _urgent = false;

  @override
  void dispose() {
    _emailCtrl.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState?.validate() ?? false) {
      _snack(
        context,
        _urgent ? 'Срочный вопрос отправлен' : 'Обращение отправлено',
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DropdownButtonFormField<String>(
            initialValue: _category,
            isExpanded: true,
            decoration: _decoration('Категория'),
            hint: const Text('Выберите категорию'),
            items: const [
              DropdownMenuItem(value: 'Оплата', child: Text('Оплата')),
              DropdownMenuItem(value: 'Доставка', child: Text('Доставка')),
              DropdownMenuItem(value: 'Приложение', child: Text('Приложение')),
            ],
            validator: (value) => value == null ? 'Выберите категорию' : null,
            onChanged: (value) => setState(() => _category = value),
          ),
          const SizedBox(height: 10),
          TextFormField(
            controller: _emailCtrl,
            keyboardType: TextInputType.emailAddress,
            decoration: _decoration('E-mail', hint: 'name@example.com'),
            validator: (value) {
              if (!(value ?? '').contains('@')) {
                return 'Введите корректный e-mail';
              }
              return null;
            },
          ),
          SwitchListTile(
            value: _urgent,
            onChanged: (value) => setState(() => _urgent = value),
            title: const Text('Срочный вопрос', style: TextStyle(fontSize: 13)),
            dense: true,
            contentPadding: EdgeInsets.zero,
          ),
          const SizedBox(height: 4),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: _submit,
              child: const Text('Отправить'),
            ),
          ),
          const DemoCaption(
            'Form проверяет и DropdownButtonFormField, и e-mail; '
            'SwitchListTile меняет текст уведомления.',
          ),
        ],
      ),
    );
  }
}

class _Demo50 extends StatelessWidget {
  const _Demo50();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: double.infinity,
          child: FilledButton.icon(
            onPressed: () {
              Navigator.of(context).push<void>(
                MaterialPageRoute<void>(builder: (_) => const _CartScreen()),
              );
            },
            icon: const Icon(Icons.shopping_cart_outlined),
            label: const Text('Открыть корзину'),
          ),
        ),
        const DemoCaption(
          'Корзина открывается отдельным маршрутом: Dismissible, количество, '
          'промокод SALE и итоговый счёт.',
        ),
      ],
    );
  }
}

class _CartItem {
  _CartItem({
    required this.id,
    required this.title,
    required this.price,
    required this.color,
  });

  final int id;
  final String title;
  final double price;
  final Color color;
  int qty = 1;
}

class _CartScreen extends StatefulWidget {
  const _CartScreen();

  @override
  State<_CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<_CartScreen> {
  final _promoCtrl = TextEditingController();
  final List<_CartItem> _items = [
    _CartItem(
      id: 1,
      title: 'Беспроводные наушники',
      price: 7490,
      color: Colors.indigo,
    ),
    _CartItem(
      id: 2,
      title: 'Механическая клавиатура',
      price: 5990,
      color: Colors.teal,
    ),
    _CartItem(
      id: 3,
      title: 'Настольная лампа',
      price: 2190,
      color: Colors.deepOrange,
    ),
  ];
  double _discount = 0;

  @override
  void dispose() {
    _promoCtrl.dispose();
    super.dispose();
  }

  double get _sum =>
      _items.fold<double>(0, (total, item) => total + item.price * item.qty);

  double get _discountValue => _sum * _discount;

  double get _total => _sum - _discountValue;

  void _decrease(_CartItem item) {
    setState(() {
      if (item.qty > 1) {
        item.qty--;
      } else {
        _items.remove(item);
      }
    });
  }

  void _increase(_CartItem item) {
    setState(() => item.qty++);
  }

  void _applyPromo() {
    if (_promoCtrl.text.trim().toUpperCase() == 'SALE') {
      setState(() => _discount = 0.10);
      _snack(context, 'Промокод SALE применён: скидка 10%');
    } else {
      _snack(context, 'Промокод не найден');
    }
  }

  Widget _buildItem(_CartItem item) {
    return Dismissible(
      key: ValueKey(item.id),
      direction: DismissDirection.endToStart,
      background: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.only(right: 20),
        alignment: Alignment.centerRight,
        decoration: BoxDecoration(
          color: Colors.red.shade600,
          borderRadius: BorderRadius.circular(12),
        ),
        child: const Icon(Icons.delete_outline, color: Colors.white),
      ),
      onDismissed: (_) {
        setState(() => _items.removeWhere((element) => element.id == item.id));
        _snack(context, 'Товар удалён');
      },
      child: Card(
        margin: const EdgeInsets.only(bottom: 8),
        child: ListTile(
          contentPadding: const EdgeInsets.symmetric(horizontal: 12),
          leading: Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: item.color.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(Icons.shopping_bag_outlined, color: item.color),
          ),
          title: Text(item.title, maxLines: 1, overflow: TextOverflow.ellipsis),
          subtitle: Text(
            _money(item.price),
            style: const TextStyle(fontSize: 12),
          ),
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                onPressed: () => _decrease(item),
                tooltip: 'Убрать',
                visualDensity: VisualDensity.compact,
                icon: const Icon(Icons.remove_circle_outline, size: 20),
              ),
              Text(
                '${item.qty}',
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              IconButton(
                onPressed: () => _increase(item),
                tooltip: 'Добавить',
                visualDensity: VisualDensity.compact,
                icon: const Icon(Icons.add_circle_outline, size: 20),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPromo() {
    return Card(
      margin: const EdgeInsets.only(top: 4, bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Expanded(
              child: TextField(
                controller: _promoCtrl,
                textCapitalization: TextCapitalization.characters,
                decoration: const InputDecoration(
                  labelText: 'Промокод',
                  hintText: 'SALE',
                  isDense: true,
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            const SizedBox(width: 8),
            FilledButton(
              onPressed: _applyPromo,
              child: const Text('Применить'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBill() {
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            InfoRow('Товары', _money(_sum)),
            InfoRow('Скидка', _money(_discountValue)),
            const Divider(),
            InfoRow('Итого', _money(_total)),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Корзина')),
      body: _items.isEmpty
          ? const Center(child: Text('Корзина пуста'))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _items.length + 2,
              itemBuilder: (context, index) {
                if (index < _items.length) return _buildItem(_items[index]);
                if (index == _items.length) return _buildPromo();
                return _buildBill();
              },
            ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: _items.isEmpty
                  ? null
                  : () => _snack(context, 'Переход к оплате (демо)'),
              child: const Text('Перейти к оплате'),
            ),
          ),
        ),
      ),
    );
  }
}
