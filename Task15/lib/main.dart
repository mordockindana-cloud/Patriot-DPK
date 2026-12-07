import 'package:flutter/material.dart';
import 't1.dart';
import 't2.dart';
import 't3.dart';
import 't4.dart';
import 'b1.dart';
import 'b2.dart';
import 'b3.dart';
import 'b4.dart';
import 'b5.dart';

void main() => runApp(const MaterialApp(home: Menu()));

class Entry {
  final String n;
  final Widget Function() b;
  final bool f;
  Entry(this.n, this.b, [this.f = false]);
}

final tasks = <Entry>[
  Entry('Тема 1. Пример: список задач с ValueKey', () => TodoListScreen(), true),
  Entry('1.1 Баг без ключа', () => TodoListScreen(mode: 1), true),
  Entry('1.2 ObjectKey', () => TodoListScreen(mode: 2), true),
  Entry('1.3 ReorderableListView', () => T13()),
  Entry('1.4 Фильтрация с сохранением стейта', () => T14()),
  Entry('1.5 AnimatedList', () => T15()),
  Entry('Тема 2. Пример: UniqueKey', () => ResetWidgetDemo()),
  Entry('2.1 Сброс секундомера', () => T21()),
  Entry('2.2 AnimatedSwitcher', () => T22()),
  Entry('2.3 Очистка TextField', () => T23()),
  Entry('2.4 Производительность ValueKey / UniqueKey', () => T24()),
  Entry('2.5 Сброс видеоплеера', () => T21(label: 'Воспроизведение')),
  Entry('Тема 3. Пример: координаты', () => TargetCoordinatesWidget()),
  Entry('Тема 3. Пример: Reparenting', () => ReparentingDemo()),
  Entry('3.1 Валидация формы', () => T31()),
  Entry('3.2 Coach Mark', () => T32()),
  Entry('3.3 Row / Column с Reparenting', () => T33()),
  Entry('3.4 Скриншот виджета', () => T34()),
  Entry('3.5 Дублирование GlobalKey', () => T35()),
  Entry('Тема 4. Пример: PageStorageKey', () => TabCatalogView()),
  Entry('4.1 Скролл в двух табах', () => T41()),
  Entry('4.2 Вложенная карусель', () => Cin(n: 20)),
  Entry('4.3 KeyedSubtree', () => T43()),
  Entry('4.4 Чтение из PageStorage', () => T44()),
  Entry('4.5 Сброс сохранённой позиции', () => T45()),
  Entry('1. Чекбоксы покупок', () => K1()),
  Entry('2. Сортируемые таймеры', () => K2()),
  Entry('3. Поля телефонов', () => K3()),
  Entry('4. Рейтинг звёздами', () => K4()),
  Entry('5. Аккордеоны', () => K5()),
  Entry('6. Цветные карточки', () => K6()),
  Entry('7. Индикатор ввода символов', () => K7()),
  Entry('8. Радио-группа доставки', () => K8()),
  Entry('9. Плеер семплов', () => K9()),
  Entry('10. Кастомные Switch', () => K10()),
  Entry('11. Плейлист', () => K11()),
  Entry('12. Канбан-доска', () => K12()),
  Entry('13. Dismissible', () => K13()),
  Entry('14. Пакетное удаление', () => K14()),
  Entry('15. Сетка с перестановкой', () => K15()),
  Entry('16. Сортировка каталога', () => K16()),
  Entry('17. Добавление в начало', () => K17()),
  Entry('18. Древовидный список', () => K18()),
  Entry('19. Карусель баннеров', () => K19()),
  Entry('20. Чат с пагинацией', () => K20()),
  Entry('21. Spotlight onboarding', () => K21()),
  Entry('22. Многошаговая анкета', () => K22()),
  Entry('23. Прокрутка к полю с ошибкой', () => K23()),
  Entry('24. Контекстное меню под карточкой', () => K24()),
  Entry('25. Экспорт визитки в PNG', () => K25()),
  Entry('26. Открытие Drawer', () => K26(), true),
  Entry('27. Анимация перелёта в корзину', () => K27(), true),
  Entry('28. Доступ к стейту плеера', () => K28()),
  Entry('29. Тултип с указателем', () => K29()),
  Entry('30. Замер высоты контента', () => K30()),
  Entry('31. Картинка в картинке', () => K31()),
  Entry('32. Смена ориентации', () => K32()),
  Entry('33. Hero Animation', () => K33()),
  Entry('34. Таблица / список', () => K34()),
  Entry('35. Сброс калькулятора по таймауту', () => K35()),
  Entry('36. Перемещение текстового поля', () => K36()),
  Entry('37. Пятнашки', () => K37()),
  Entry('38. Перезапуск анимации салюта', () => K38()),
  Entry('39. Слайдер сравнения', () => K39()),
  Entry('40. Перенос между вкладками', () => K40()),
  Entry('41. Скролл в 4 вкладках', () => K41()),
  Entry('42. Карусели онлайн-кинотеатра', () => Cin(n: 10)),
  Entry('43. Очистка скролла при выходе', () => K43()),
  Entry('44. ExpansionTile + PageStorageKey', () => K44()),
  Entry('45. Фильтр цен в диалоге', () => K45()),
  Entry('46. GlobalKey vs ValueKey (1000)', () => K46()),
  Entry('47. KeyedSubtree для внешнего виджета', () => K47()),
  Entry('50. Конструктор дашборда', () => K50()),
];

class Menu extends StatelessWidget {
  const Menu({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('tusk15: Keys')),
        body: ListView(children: [
          for (final e in tasks)
            ListTile(
              title: Text(e.n),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => e.f
                      ? e.b()
                      : Scaffold(appBar: AppBar(title: Text(e.n)), body: e.b()),
                ),
              ),
            )
        ]),
      );
}
