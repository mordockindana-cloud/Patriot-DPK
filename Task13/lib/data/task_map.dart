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
  TaskBlock('Блок 1. StatelessWidget и декомпозиция', [
    TaskEntry(1, 'Визитка специалиста', 'Тема 1 · карточка', TaskStatus.done),
    TaskEntry(
      2,
      'Плитка характеристик товара',
      'Тема 1 · плитка',
      TaskStatus.done,
    ),
    TaskEntry(3, 'Рейтинг звездами', 'Тема 1 · 4.5 звезды', TaskStatus.done),
    TaskEntry(4, 'Бейдж статуса заказа', 'Тема 1 · enum', TaskStatus.done),
    TaskEntry(5, 'Прогресс с процентами', 'Тема 1 · Stack', TaskStatus.done),
    TaskEntry(
      6,
      'Цитата с декоративной линией',
      'Тема 1 · цитата',
      TaskStatus.done,
    ),
    TaskEntry(7, 'Карточка баланса', 'Тема 1 · градиент', TaskStatus.done),
    TaskEntry(
      8,
      'Элемент настроек с переключателем',
      'Тема 1 · Switch',
      TaskStatus.done,
    ),
    TaskEntry(
      9,
      'Тег категории со счетчиком',
      'Тема 1 · ActionChip',
      TaskStatus.done,
    ),
    TaskEntry(
      10,
      'Экран пустой выдачи',
      'Тема 1 · Empty State',
      TaskStatus.done,
    ),
  ]),
  TaskBlock('Блок 2. StatefulWidget и жизненный цикл', [
    TaskEntry(
      11,
      'Интерактивная кнопка-лайк',
      'Тема 2 · AnimatedScale',
      TaskStatus.done,
    ),
    TaskEntry(12, 'Секундомер тренировки', 'Тема 2 · Timer', TaskStatus.done),
    TaskEntry(13, 'Аккордеон', 'Тема 2 · AnimatedSize', TaskStatus.done),
    TaskEntry(
      14,
      'Поле ввода с маской телефона',
      'Тема 2 · controller',
      TaskStatus.done,
    ),
    TaskEntry(
      15,
      'Детектор сворачивания экрана',
      'Тема 2 · Observer',
      TaskStatus.done,
    ),
    TaskEntry(16, 'Счетчик символов', 'Тема 2 · 200 знаков', TaskStatus.done),
    TaskEntry(
      17,
      'Динамический переключатель вкладок',
      'Тема 2 · custom tabs',
      TaskStatus.done,
    ),
    TaskEntry(18, 'Ползунок громкости', 'Тема 2 · Slider', TaskStatus.done),
    TaskEntry(
      19,
      'Переключатель видимости пароля',
      'Тема 2 · obscureText',
      TaskStatus.done,
    ),
    TaskEntry(
      20,
      'Автоматический переход фокуса',
      'Тема 2 · SMS-код',
      TaskStatus.done,
    ),
  ]),
  TaskBlock('Блок 3. BuildContext, темы и Inherited-навигация', [
    TaskEntry(
      21,
      'Адаптивный размер шрифта',
      'Тема 3 · 5% ширины',
      TaskStatus.done,
    ),
    TaskEntry(
      22,
      'Диалог подтверждения',
      'Тема 3 · Future<bool?>',
      TaskStatus.done,
    ),
    TaskEntry(23, 'SnackBar с отменой', 'Тема 3 · Undo', TaskStatus.done),
    TaskEntry(
      24,
      'Проверка темной темы',
      'Тема 3 · brightness',
      TaskStatus.done,
    ),
    TaskEntry(
      25,
      'Глубокий поиск формы',
      'Тема 3 · Form.maybeOf',
      TaskStatus.done,
    ),
    TaskEntry(
      26,
      'Высота статус-бара',
      'Тема 3 · padding.top',
      TaskStatus.done,
    ),
    TaskEntry(
      27,
      'Программное закрытие клавиатуры',
      'Тема 3 · unfocus',
      TaskStatus.done,
    ),
    TaskEntry(28, 'Аргументы маршрута', 'Тема 3 · ModalRoute', TaskStatus.done),
    TaskEntry(
      29,
      'Диалог выбора цвета',
      'Тема 3 · showDialog',
      TaskStatus.done,
    ),
    TaskEntry(
      30,
      'Изоляция локальной темы',
      'Тема 3 · Theme nesting',
      TaskStatus.done,
    ),
  ]),
  TaskBlock('Блок 4. Состояние и ключи (Keys)', [
    TaskEntry(
      31,
      'To-Do с перестановкой',
      'Тема 4 · ReorderableListView',
      TaskStatus.done,
    ),
    TaskEntry(32, 'Удаление свайпом', 'Тема 4 · Dismissible', TaskStatus.done),
    TaskEntry(
      33,
      'Сброс формы по кнопке',
      'Тема 4 · GlobalKey<FormState>',
      TaskStatus.done,
    ),
    TaskEntry(
      34,
      'Сохранение позиции скролла',
      'Тема 4 · PageStorageKey',
      TaskStatus.done,
    ),
    TaskEntry(
      35,
      'Анимация замены виджета',
      'Тема 4 · AnimatedSwitcher',
      TaskStatus.done,
    ),
    TaskEntry(
      36,
      'ObjectKey для сущности',
      'Тема 4 · ObjectKey',
      TaskStatus.done,
    ),
    TaskEntry(
      37,
      'Сброс стейта калькулятора',
      'Тема 4 · UniqueKey',
      TaskStatus.done,
    ),
    TaskEntry(
      38,
      'Размер отрендеренного виджета',
      'Тема 4 · currentContext.size',
      TaskStatus.done,
    ),
    TaskEntry(
      39,
      'Дублирование GlobalKey',
      'docs/TASKS_MAP.md',
      TaskStatus.doc,
    ),
    TaskEntry(
      40,
      'Перенос виджета между родителями',
      'Тема 4 · GlobalKey',
      TaskStatus.done,
    ),
  ]),
  TaskBlock('Блок 5. Scaffold и композиция', [
    TaskEntry(
      41,
      'Профиль с растягивающейся шапкой',
      'Тема 5 · SliverAppBar',
      TaskStatus.done,
    ),
    TaskEntry(
      42,
      'Плавающая нижняя шторка',
      'Тема 5 · bottomSheet',
      TaskStatus.done,
    ),
    TaskEntry(43, 'Экран с двумя FAB', 'Тема 5 · Row FAB', TaskStatus.done),
    TaskEntry(44, 'Настройки с секциями', 'Тема 5 · группы', TaskStatus.done),
    TaskEntry(45, 'Шапка с волной', 'Тема 5 · ClipPath', TaskStatus.done),
    TaskEntry(
      46,
      'Заказ с закрепленным подвалом',
      'Тема 5 · pinned footer',
      TaskStatus.done,
    ),
    TaskEntry(
      47,
      'Полноэкранный оверлей загрузки',
      'Тема 5 · Stack',
      TaskStatus.done,
    ),
    TaskEntry(
      48,
      'Drawer с анимацией профиля',
      'Тема 5 · AnimatedContainer',
      TaskStatus.done,
    ),
    TaskEntry(
      49,
      'Вложенные навигаторы',
      'Тема 5 · Navigator',
      TaskStatus.done,
    ),
    TaskEntry(
      50,
      'Экран мобильного банка',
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
