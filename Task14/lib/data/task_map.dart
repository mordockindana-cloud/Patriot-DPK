enum TaskStatus { done, artifact, doc }

class TaskEntry {
  const TaskEntry(this.number, this.title, this.artifact, this.status);

  final int number;
  final String title;
  final String artifact;
  final TaskStatus status;
}

class TaskBlock {
  const TaskBlock(this.title, this.tasks);

  final String title;
  final List<TaskEntry> tasks;
}

const taskBlocks = <TaskBlock>[
  TaskBlock('Блок 1. Контейнеры и геометрия', [
    TaskEntry(
      1,
      'Карточка баланса с неоновым свечением',
      'Тема 1 · BoxShadow',
      TaskStatus.done,
    ),
    TaskEntry(2, 'Аватар с рамкой-вырезом', 'Тема 1 · Stack', TaskStatus.done),
    TaskEntry(
      3,
      'Кнопка с фиксированным соотношением',
      'Тема 1 · AspectRatio',
      TaskStatus.done,
    ),
    TaskEntry(
      4,
      'Контейнер с пунктирной границей',
      'Тема 1 · CustomPainter',
      TaskStatus.done,
    ),
    TaskEntry(
      5,
      'Адаптивный отступ под нижнюю панель',
      'Тема 1 · MediaQuery',
      TaskStatus.done,
    ),
    TaskEntry(
      6,
      'Ограничитель максимальной ширины',
      'Тема 1 · ConstrainedBox',
      TaskStatus.done,
    ),
    TaskEntry(
      7,
      'Индикатор онлайн-статуса',
      'Тема 1 · Stack + Positioned',
      TaskStatus.done,
    ),
    TaskEntry(
      8,
      'Центрирование с выталкиванием',
      'Тема 1 · Spacer',
      TaskStatus.done,
    ),
    TaskEntry(
      9,
      'Карточка тарифа с ярлыком «Хит»',
      'Тема 1 · Transform.rotate',
      TaskStatus.done,
    ),
    TaskEntry(
      10,
      'Контейнер с размытием стекла',
      'Тема 1 · BackdropFilter',
      TaskStatus.done,
    ),
  ]),
  TaskBlock('Блок 2. Строки, колонки и автоперенос', [
    TaskEntry(
      11,
      'Чат-сообщение переменной ширины',
      'Тема 2 · ConstrainedBox',
      TaskStatus.done,
    ),
    TaskEntry(
      12,
      'Строка статуса рейса',
      'Тема 2 · Expanded + Divider',
      TaskStatus.done,
    ),
    TaskEntry(
      13,
      'Сетка выбора времени доставки',
      'Тема 2 · Wrap',
      TaskStatus.done,
    ),
    TaskEntry(
      14,
      'Строка с обрезкой текста',
      'Тема 2 · ellipsis',
      TaskStatus.done,
    ),
    TaskEntry(
      15,
      'Карточка отзыва со звездами',
      'Тема 2 · Column',
      TaskStatus.done,
    ),
    TaskEntry(
      16,
      'Равномерное распределение 4 кнопок',
      'Тема 2 · spaceEvenly',
      TaskStatus.done,
    ),
    TaskEntry(
      17,
      'Колонка с прижатием по левому краю',
      'Тема 2 · CrossAxisAlignment',
      TaskStatus.done,
    ),
    TaskEntry(
      18,
      'Индикатор этапов заказа',
      'Тема 2 · Row + линии',
      TaskStatus.done,
    ),
    TaskEntry(19, 'Сложный бейдж скидки', 'Тема 2 · RichText', TaskStatus.done),
    TaskEntry(
      20,
      'Список характеристик автомобиля',
      'Тема 2 · VerticalDivider',
      TaskStatus.done,
    ),
  ]),
  TaskBlock('Блок 3. Списки и сетки', [
    TaskEntry(
      21,
      'Каталог интернет-магазина 2х2',
      'Тема 3 · GridView.builder',
      TaskStatus.done,
    ),
    TaskEntry(
      22,
      'Список контактов с разделителями',
      'Тема 3 · ListView.separated',
      TaskStatus.done,
    ),
    TaskEntry(
      23,
      'Горизонтальная карусель карточек',
      'Тема 3 · Axis.horizontal',
      TaskStatus.done,
    ),
    TaskEntry(
      24,
      'Список с удалением свайпом',
      'Тема 3 · Dismissible',
      TaskStatus.done,
    ),
    TaskEntry(
      25,
      'Автоматическая прокрутка к началу',
      'Тема 3 · animateTo',
      TaskStatus.done,
    ),
    TaskEntry(
      26,
      'Список с индикатором обновления',
      'Тема 3 · RefreshIndicator',
      TaskStatus.done,
    ),
    TaskEntry(
      27,
      'Сетка адаптивной ширины',
      'Тема 3 · MaxCrossAxisExtent',
      TaskStatus.done,
    ),
    TaskEntry(
      28,
      'Плитка настройки с раскрытием',
      'Тема 3 · ExpansionTile',
      TaskStatus.done,
    ),
    TaskEntry(
      29,
      'Список чатов с непрочитанными',
      'Тема 3 · ListTile + badge',
      TaskStatus.done,
    ),
    TaskEntry(
      30,
      'Шапка со сжатием при скролле',
      'Тема 3 · SliverAppBar',
      TaskStatus.done,
    ),
  ]),
  TaskBlock('Блок 4. Интерактивность и жесты', [
    TaskEntry(
      31,
      'Кнопка с индикатором прогресса',
      'Тема 4 · CircularProgressIndicator',
      TaskStatus.done,
    ),
    TaskEntry(
      32,
      'Масштабирование изображения',
      'Тема 4 · InteractiveViewer',
      TaskStatus.done,
    ),
    TaskEntry(
      33,
      'Переключатель тарифов',
      'Тема 4 · SegmentedButton',
      TaskStatus.done,
    ),
    TaskEntry(
      34,
      'Перетаскивание в корзину',
      'Тема 4 · Draggable + DragTarget',
      TaskStatus.done,
    ),
    TaskEntry(
      35,
      'Карточка со звуковым откликом',
      'Тема 4 · HapticFeedback',
      TaskStatus.done,
    ),
    TaskEntry(
      36,
      'Счетчик лайков с удержанием',
      'Тема 4 · onLongPress',
      TaskStatus.done,
    ),
    TaskEntry(
      37,
      'Кнопка подтверждения свайпом',
      'Тема 4 · onHorizontalDragUpdate',
      TaskStatus.done,
    ),
    TaskEntry(
      38,
      'Перехватчик кликов на фоне',
      'Тема 4 · ModalBarrier',
      TaskStatus.done,
    ),
    TaskEntry(
      39,
      'Кнопка с таймером блокировки',
      'Тема 4 · Timer',
      TaskStatus.done,
    ),
    TaskEntry(
      40,
      'Жест смахивания назад',
      'Тема 4 · onHorizontalDragEnd',
      TaskStatus.done,
    ),
  ]),
  TaskBlock('Блок 5. Формы и комплексные экраны', [
    TaskEntry(
      41,
      'Экран регистрации с валидацией',
      'Тема 5 · Form',
      TaskStatus.done,
    ),
    TaskEntry(
      42,
      'Выбор способа оплаты',
      'Тема 5 · RadioListTile',
      TaskStatus.done,
    ),
    TaskEntry(43, 'Поле ввода пин-кода', 'Тема 5 · FocusNode', TaskStatus.done),
    TaskEntry(
      44,
      'Форма отзыва с рейтингом',
      'Тема 5 · TextFormField',
      TaskStatus.done,
    ),
    TaskEntry(
      45,
      'Поле поиска с очисткой',
      'Тема 5 · suffixIcon',
      TaskStatus.done,
    ),
    TaskEntry(46, 'Калькулятор кредита', 'Тема 5 · Slider', TaskStatus.done),
    TaskEntry(
      47,
      'Выбор даты через календарь',
      'Тема 5 · showDatePicker',
      TaskStatus.done,
    ),
    TaskEntry(
      48,
      'Оформление заказа с проверкой',
      'Тема 5 · disabled button',
      TaskStatus.done,
    ),
    TaskEntry(
      49,
      'Форма обратной связи',
      'Тема 5 · DropdownMenu',
      TaskStatus.done,
    ),
    TaskEntry(
      50,
      'Экран корзины маркетплейса',
      'Тема 5 · production',
      TaskStatus.done,
    ),
  ]),
];

List<TaskEntry> get allTasks => [
  for (final block in taskBlocks) ...block.tasks,
];

int countByStatus(TaskStatus status) =>
    allTasks.where((task) => task.status == status).length;
