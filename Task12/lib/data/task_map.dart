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
  TaskBlock('Блок 1. Растровая графика и адаптивность', [
    TaskEntry(1, 'Адаптивный баннер 1x–3x', 'Тема 1 · плотности', TaskStatus.done),
    TaskEntry(2, 'Ограничение декодирования cacheHeight', 'Тема 1 · галерея', TaskStatus.done),
    TaskEntry(3, 'Плейсхолдер BlurHash', 'docs/TASKS_MAP.md', TaskStatus.doc),
    TaskEntry(4, 'Круглый аватар с рамкой', 'Тема 1 · аватар', TaskStatus.done),
    TaskEntry(5, 'Фоновый паттерн с повторением', 'Тема 1 · ImageRepeat', TaskStatus.done),
    TaskEntry(6, 'Конвертация PNG в WebP', 'docs/TASKS_MAP.md', TaskStatus.doc),
    TaskEntry(7, 'Инверсия логотипа в тёмной теме', 'Тема 2 · ColorFilter', TaskStatus.done),
    TaskEntry(8, 'Параллакс фонового ассета', 'docs/TASKS_MAP.md', TaskStatus.doc),
    TaskEntry(9, 'Сравнение «До/После»', 'Тема 1 · слайдер', TaskStatus.done),
    TaskEntry(10, 'Пакетный precache изображений', 'Тема 5 · прогрев', TaskStatus.artifact),
  ]),
  TaskBlock('Блок 2. SVG и Lottie', [
    TaskEntry(11, 'Интерактивная SVG-карта', 'assets/icons/map.svg', TaskStatus.doc),
    TaskEntry(12, 'Статусы доставки через Lottie', 'Тема 2 · анимации', TaskStatus.done),
    TaskEntry(13, 'Анимированный таббар', 'docs/TASKS_MAP.md', TaskStatus.doc),
    TaskEntry(14, 'Полноэкранная анимация успеха', 'Тема 2 · overlay', TaskStatus.artifact),
    TaskEntry(15, 'Смена цвета Lottie через ValueDelegate', 'docs/TASKS_MAP.md', TaskStatus.doc),
    TaskEntry(16, 'SVG-инфографика с акцентом темы', 'Тема 2 · перекраска', TaskStatus.done),
    TaskEntry(17, 'Lottie в PageView', 'docs/TASKS_MAP.md', TaskStatus.doc),
    TaskEntry(18, 'Сетка бейджей с блокировкой', 'Тема 2 · бейджи', TaskStatus.done),
    TaskEntry(19, 'Кнопка с Lottie-спиннером', 'Тема 2 · заказ', TaskStatus.done),
    TaskEntry(20, 'Аудит FPS для SVG', 'docs/TASKS_MAP.md', TaskStatus.doc),
  ]),
  TaskBlock('Блок 3. Шрифты и типографика', [
    TaskEntry(21, 'Масштабирование под textScaler', 'Тема 3 · масштаб', TaskStatus.done),
    TaskEntry(22, 'Таймер с табличными цифрами', 'Тема 3 · таймер', TaskStatus.done),
    TaskEntry(23, 'Стилизованная буквица', 'Тема 3 · Drop Cap', TaskStatus.done),
    TaskEntry(24, 'Собственный шрифт иконок', 'docs/TASKS_MAP.md', TaskStatus.doc),
    TaskEntry(25, 'Font fallback для иероглифов', 'Тема 3 · fallback', TaskStatus.done),
    TaskEntry(26, 'Градиент на тексте через ShaderMask', 'Тема 3 · заголовок', TaskStatus.done),
    TaskEntry(27, 'Трекинг и кернинг заголовка', 'Тема 3 · карта', TaskStatus.done),
    TaskEntry(28, 'Раздельные шрифты для локалей', 'docs/TASKS_MAP.md', TaskStatus.doc),
    TaskEntry(29, 'Локальные шрифты без сети', 'assets/fonts/', TaskStatus.done),
    TaskEntry(30, 'Селектор шрифтов читалки', 'Тема 3 · селектор', TaskStatus.done),
  ]),
  TaskBlock('Блок 4. JSON, файлы и бинарные данные', [
    TaskEntry(31, 'Каталог стран с кодами', 'Тема 4 · страны', TaskStatus.done),
    TaskEntry(32, 'CSV городов и поиск', 'Тема 4 · города', TaskStatus.done),
    TaskEntry(33, 'Конфигурация темы из JSON', 'Тема 4 · палитра', TaskStatus.done),
    TaskEntry(34, 'FAQ на ExpansionTile', 'Тема 4 · вопросы', TaskStatus.done),
    TaskEntry(35, 'Билеты ПДД из ассетов', 'docs/TASKS_MAP.md', TaskStatus.doc),
    TaskEntry(36, 'Рендер Markdown-документа', 'docs/TASKS_MAP.md', TaskStatus.doc),
    TaskEntry(37, 'Сертификат public.pem', 'docs/TASKS_MAP.md', TaskStatus.doc),
    TaskEntry(38, 'Unit-тест валидности JSON', 'test/assets_test.dart', TaskStatus.done),
    TaskEntry(39, 'Эмулятор задержки локального API', 'Тема 4 · 500 мс', TaskStatus.done),
    TaskEntry(40, 'Распаковка ZIP в хранилище', 'Тема 4 · архив', TaskStatus.done),
  ]),
  TaskBlock('Блок 5. Предзагрузка, память и кодогенерация', [
    TaskEntry(41, 'Типобезопасный FlutterGen', 'lib/gen/assets.gen.dart', TaskStatus.done),
    TaskEntry(42, 'Профилирование памяти в DevTools', 'docs/TASKS_MAP.md', TaskStatus.doc),
    TaskEntry(43, 'Очистка imageCache', 'Тема 5 · кэш', TaskStatus.done),
    TaskEntry(44, 'Сплэш с прогревом ассетов', 'Тема 5 · прогрев', TaskStatus.artifact),
    TaskEntry(45, 'Пакет shared_ui с ресурсами', 'docs/TASKS_MAP.md', TaskStatus.doc),
    TaskEntry(46, 'CI-контроль размера ассетов', 'ci/scripts/check_assets.ps1', TaskStatus.done),
    TaskEntry(47, 'cacheWidth от ширины экрана', 'Тема 5 · адаптив', TaskStatus.done),
    TaskEntry(48, 'Отключение Lottie на слабых устройствах', 'docs/TASKS_MAP.md', TaskStatus.doc),
    TaskEntry(49, 'SVG в CustomPainter', 'docs/TASKS_MAP.md', TaskStatus.doc),
    TaskEntry(50, 'Production audit ресурсов', 'ci/scripts/check_assets.ps1', TaskStatus.artifact),
  ]),
];

List<TaskEntry> get allTasks => [for (final block in taskBlocks) ...block.tasks];

int countByStatus(TaskStatus status) =>
    allTasks.where((task) => task.status == status).length;
