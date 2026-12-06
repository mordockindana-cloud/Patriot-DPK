import 'dart:async';

import 'package:flutter/services.dart' show HapticFeedback;
import 'package:material_ui/material_ui.dart';

import '../widgets/lab_widgets.dart';

class Block4Screen extends StatelessWidget {
  const Block4Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Тема 4 · Интерактивность и жесты')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          _ThemeHeader(),
          SectionCard(
            title: '31. Кнопка с индикатором прогресса',
            subtitle: 'FilledButton блокируется и показывает CircularProgressIndicator',
            child: _Demo31(),
          ),
          SectionCard(
            title: '32. Масштабирование изображения',
            subtitle: 'InteractiveViewer с максимальным масштабом 4',
            child: _Demo32(),
          ),
          SectionCard(
            title: '33. Переключатель тарифов',
            subtitle: 'SegmentedButton переключает тариф и цену',
            child: _Demo33(),
          ),
          SectionCard(
            title: '34. Перетаскивание в корзину',
            subtitle: 'Draggable и DragTarget с подсветкой зоны',
            child: _Demo34(),
          ),
          SectionCard(
            title: '35. Карточка со звуковым откликом',
            subtitle: 'InkWell и HapticFeedback.lightImpact()',
            child: _Demo35(),
          ),
          SectionCard(
            title: '36. Счетчик лайков с удержанием',
            subtitle: 'GestureDetector: тап и длительное нажатие',
            child: _Demo36(),
          ),
          SectionCard(
            title: '37. Кнопка подтверждения свайпом',
            subtitle: 'Свайп-ползунок подтверждения оплаты',
            child: _Demo37(),
          ),
          SectionCard(
            title: '38. Перехватчик кликов на фоне',
            subtitle: 'ModalBarrier блокирует нажатия по фону',
            child: _Demo38(),
          ),
          SectionCard(
            title: '39. Кнопка с таймером блокировки',
            subtitle: 'Кнопка с обратным отсчётом блокировки',
            child: _Demo39(),
          ),
          SectionCard(
            title: '40. Жест смахивания назад',
            subtitle: 'Свайп от левого края закрывает экран',
            child: _Demo40(),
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
    final theme = Theme.of(context);
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Тема 4 · Кнопки, InkWell и жесты',
              style: theme.textTheme.titleMedium,
            ),
            const SizedBox(height: 6),
            const Text(
              'Material 3 даёт ElevatedButton, FilledButton, OutlinedButton и '
              'TextButton. InkWell добавляет чернильную волну и требует '
              'Material-предка, GestureDetector перехватывает сложные жесты '
              'без анимации.',
            ),
            const SizedBox(height: 10),
            const Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                _Tag('3 кнопки'),
                _Tag('InkWell ripple'),
                _Tag('Double tap'),
                _Tag('FAB extended'),
                _Tag('onPanUpdate маркер'),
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
      label: Text(label),
      visualDensity: VisualDensity.compact,
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
      labelPadding: const EdgeInsets.symmetric(horizontal: 4),
    );
  }
}

class _Demo31 extends StatefulWidget {
  const _Demo31();

  @override
  State<_Demo31> createState() => _Demo31State();
}

class _Demo31State extends State<_Demo31> {
  Timer? _timer;
  bool _loading = false;
  bool _paid = false;

  void _pay() {
    setState(() {
      _loading = true;
      _paid = false;
    });
    _timer?.cancel();
    _timer = Timer(const Duration(seconds: 2), () {
      if (!mounted) {
        return;
      }
      setState(() {
        _loading = false;
        _paid = true;
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FilledButton.icon(
          onPressed: _loading ? null : _pay,
          icon: _loading
              ? const SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Icon(Icons.payment),
          label: Text(_loading ? 'Обработка...' : 'Оплатить 1 290 ₽'),
        ),
        if (_paid) ...[
          const SizedBox(height: 10),
          const Row(
            children: [
              Icon(Icons.check_circle, color: Colors.green, size: 20),
              SizedBox(width: 6),
              Text('Оплачено', style: TextStyle(color: Colors.green)),
            ],
          ),
        ],
        const DemoCaption(
          'Во время обработки кнопка недоступна; таймер отменяется в dispose.',
        ),
      ],
    );
  }
}

class _Demo32 extends StatelessWidget {
  const _Demo32();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 220,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: InteractiveViewer(
              maxScale: 4,
              child: Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Colors.indigo, Colors.teal],
                  ),
                ),
                child: const Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.photo_camera_back,
                        color: Colors.white,
                        size: 48,
                      ),
                      SizedBox(height: 8),
                      Text(
                        'Щипок для масштаба',
                        style: TextStyle(color: Colors.white),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
        const DemoCaption(
          'InteractiveViewer поддерживает щипок и перетаскивание при масштабе до 4×.',
        ),
      ],
    );
  }
}

class _Demo33 extends StatefulWidget {
  const _Demo33();

  @override
  State<_Demo33> createState() => _Demo33State();
}

class _Demo33State extends State<_Demo33> {
  static const Map<String, String> _prices = {
    'day': '199 ₽/день',
    'month': '990 ₽/мес',
    'year': '9 900 ₽/год',
  };

  String _period = 'month';

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SegmentedButton<String>(
          showSelectedIcon: false,
          segments: const [
            ButtonSegment(value: 'day', label: Text('День')),
            ButtonSegment(value: 'month', label: Text('Месяц')),
            ButtonSegment(value: 'year', label: Text('Год')),
          ],
          selected: {_period},
          onSelectionChanged: (selection) {
            setState(() => _period = selection.first);
          },
        ),
        const SizedBox(height: 12),
        Text(
          _prices[_period]!,
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const DemoCaption(
          'SegmentedButton хранит выбранное значение в множестве из одного элемента.',
        ),
      ],
    );
  }
}

class _Demo34 extends StatefulWidget {
  const _Demo34();

  @override
  State<_Demo34> createState() => _Demo34State();
}

class _Demo34State extends State<_Demo34> {
  int _inCart = 0;

  Widget _productCard() {
    final colors = Theme.of(context).colorScheme;
    return Container(
      width: 150,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: colors.primaryContainer,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.local_cafe, color: colors.onPrimaryContainer),
          const SizedBox(width: 8),
          Flexible(
            child: Text(
              'Кофе · 350 ₽',
              style: TextStyle(color: colors.onPrimaryContainer),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Draggable<String>(
          data: 'Кофе',
          feedback: Material(
            elevation: 6,
            borderRadius: BorderRadius.circular(12),
            child: Container(
              width: 150,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: colors.primaryContainer,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                'Кофе · 350 ₽',
                style: TextStyle(color: colors.onPrimaryContainer),
              ),
            ),
          ),
          childWhenDragging: Opacity(opacity: 0.4, child: _productCard()),
          child: _productCard(),
        ),
        const SizedBox(height: 12),
        DragTarget<String>(
          onAcceptWithDetails: (details) {
            setState(() => _inCart++);
            ScaffoldMessenger.of(context)
              ..hideCurrentSnackBar()
              ..showSnackBar(
                SnackBar(content: Text('${details.data} добавлен в корзину')),
              );
          },
          builder: (context, candidateData, rejectedData) {
            final highlighted = candidateData.isNotEmpty;
            return Container(
              width: double.infinity,
              height: 80,
              alignment: Alignment.center,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: highlighted
                    ? colors.primary.withValues(alpha: 0.12)
                    : colors.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: highlighted ? colors.primary : colors.outline,
                  width: highlighted ? 2 : 1,
                ),
              ),
              child: Text(
                'Перетащите товар сюда · в корзине: $_inCart',
                textAlign: TextAlign.center,
              ),
            );
          },
        ),
        const DemoCaption(
          'Draggable создаёт перетаскиваемый элемент, DragTarget принимает его.',
        ),
      ],
    );
  }
}

class _Demo35 extends StatefulWidget {
  const _Demo35();

  @override
  State<_Demo35> createState() => _Demo35State();
}

class _Demo35State extends State<_Demo35> {
  int _taps = 0;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Material(
          color: colors.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(12),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            borderRadius: BorderRadius.circular(12),
            onTap: () {
              HapticFeedback.lightImpact();
              setState(() => _taps++);
            },
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Icon(Icons.vibration, color: colors.primary),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Тактильный отклик'),
                        Text('Нажатий: $_taps'),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        const DemoCaption(
          'InkWell требует Material-предка; на вебе вибрация может игнорироваться.',
        ),
      ],
    );
  }
}

class _Demo36 extends StatefulWidget {
  const _Demo36();

  @override
  State<_Demo36> createState() => _Demo36State();
}

class _Demo36State extends State<_Demo36> {
  int _likes = 0;
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Center(
          child: GestureDetector(
            onTap: () => setState(() => _likes++),
            onLongPress: () => setState(() => _likes += 10),
            onTapDown: (_) => setState(() => _pressed = true),
            onTapUp: (_) => setState(() => _pressed = false),
            onTapCancel: () => setState(() => _pressed = false),
            child: AnimatedScale(
              scale: _pressed ? 1.15 : 1,
              duration: const Duration(milliseconds: 120),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 16,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.favorite, color: Colors.red, size: 32),
                      const SizedBox(width: 10),
                      Text(
                        '$_likes',
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
        const DemoCaption(
          'Тап +1, удержание +10; масштаб меняется по onTapDown/onTapUp.',
        ),
      ],
    );
  }
}

class _Demo37 extends StatefulWidget {
  const _Demo37();

  @override
  State<_Demo37> createState() => _Demo37State();
}

class _Demo37State extends State<_Demo37> {
  double _drag = 0;
  bool _paid = false;

  void _reset() {
    setState(() {
      _paid = false;
      _drag = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return LayoutBuilder(
      builder: (context, constraints) {
        final track = (constraints.maxWidth - 56)
            .clamp(0.0, double.infinity)
            .toDouble();
        if (_paid) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: double.infinity,
                height: 56,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: Colors.green.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(28),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.check_circle, color: Colors.green),
                    SizedBox(width: 8),
                    Text('Оплачено', style: TextStyle(color: Colors.green)),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              TextButton(onPressed: _reset, child: const Text('Сбросить')),
            ],
          );
        }
        return SizedBox(
          height: 56,
          child: Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: colors.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(28),
            ),
            child: Stack(
              children: [
                Center(
                  child: Opacity(
                    opacity: _drag > 4 ? 0 : 1,
                    child: const Text('Сдвиньте для оплаты'),
                  ),
                ),
                Positioned(
                  left: _drag,
                  top: 0,
                  child: GestureDetector(
                    onHorizontalDragUpdate: (details) {
                      setState(() {
                        _drag = (_drag + details.delta.dx)
                            .clamp(0.0, track)
                            .toDouble();
                      });
                    },
                    onHorizontalDragEnd: (_) {
                      if (track > 0 && _drag >= track * 0.8) {
                        setState(() => _paid = true);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Платёж подтверждён')),
                        );
                      } else {
                        setState(() => _drag = 0);
                      }
                    },
                    child: Container(
                      width: 56,
                      height: 56,
                      decoration: BoxDecoration(
                        color: colors.primary,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(Icons.arrow_forward, color: colors.onPrimary),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _Demo38 extends StatefulWidget {
  const _Demo38();

  @override
  State<_Demo38> createState() => _Demo38State();
}

class _Demo38State extends State<_Demo38> {
  bool _blocked = false;
  int _clicks = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        OutlinedButton.icon(
          onPressed: () => setState(() => _blocked = !_blocked),
          icon: const Icon(Icons.lock_open),
          label: const Text('Открыть модальное окно'),
        ),
        const SizedBox(height: 10),
        SizedBox(
          width: double.infinity,
          height: 220,
          child: Stack(
            children: [
              Positioned.fill(
                child: Card(
                  margin: EdgeInsets.zero,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('Кликов по кнопке: $_clicks'),
                        const SizedBox(height: 12),
                        FilledButton(
                          onPressed: () => setState(() => _clicks++),
                          child: const Text('Нажать'),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              if (_blocked)
                const Positioned.fill(
                  child: ModalBarrier(
                    dismissible: false,
                    color: Colors.black54,
                  ),
                ),
              if (_blocked)
                Center(
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'Модальное окно',
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          const SizedBox(height: 4),
                          const Text('Фон заблокирован'),
                          const SizedBox(height: 12),
                          FilledButton(
                            onPressed: () => setState(() => _blocked = false),
                            child: const Text('Закрыть'),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
        const DemoCaption(
          'ModalBarrier перехватывает нажатия по фону, пока окно открыто.',
        ),
      ],
    );
  }
}

class _Demo39 extends StatefulWidget {
  const _Demo39();

  @override
  State<_Demo39> createState() => _Demo39State();
}

class _Demo39State extends State<_Demo39> {
  Timer? _timer;
  int _cooldown = 0;
  int _sent = 0;

  void _send() {
    setState(() {
      _sent++;
      _cooldown = 2;
    });
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      setState(() {
        _cooldown--;
        if (_cooldown <= 0) {
          _cooldown = 0;
          timer.cancel();
        }
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FilledButton(
          onPressed: _cooldown > 0 ? null : _send,
          child: Text(_cooldown > 0 ? 'Подождите $_cooldown c' : 'Отправить'),
        ),
        const SizedBox(height: 8),
        Text('Отправлено: $_sent'),
        const DemoCaption(
          'После отправки кнопка блокируется на 2 секунды через Timer.periodic.',
        ),
      ],
    );
  }
}

class _Demo40 extends StatefulWidget {
  const _Demo40();

  @override
  State<_Demo40> createState() => _Demo40State();
}

class _Demo40State extends State<_Demo40> {
  double _dx = 0;
  bool _tracking = false;
  bool _closed = false;

  void _return() {
    setState(() {
      _closed = false;
      _dx = 0;
      _tracking = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          behavior: HitTestBehavior.opaque,
          onHorizontalDragStart: (details) {
            if (details.localPosition.dx < 40 && !_closed) {
              setState(() {
                _tracking = true;
                _dx = 0;
              });
            }
          },
          onHorizontalDragUpdate: (details) {
            if (!_tracking || _closed) {
              return;
            }
            setState(() {
              _dx = (_dx + details.delta.dx).clamp(0.0, 240.0).toDouble();
            });
          },
          onHorizontalDragEnd: (_) {
            if (!_tracking) {
              return;
            }
            if (_dx > 80) {
              setState(() {
                _closed = true;
                _dx = 0;
                _tracking = false;
              });
              ScaffoldMessenger.of(context)
                  .showSnackBar(const SnackBar(content: Text('Назад')));
            } else {
              setState(() {
                _dx = 0;
                _tracking = false;
              });
            }
          },
          onHorizontalDragCancel: () {
            if (!_tracking) {
              return;
            }
            setState(() {
              _dx = 0;
              _tracking = false;
            });
          },
          child: SizedBox(
            height: 160,
            child: _closed
                ? Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text('Экран закрыт'),
                        const SizedBox(height: 8),
                        FilledButton(
                          onPressed: _return,
                          child: const Text('Вернуть'),
                        ),
                      ],
                    ),
                  )
                : Stack(
                    clipBehavior: Clip.hardEdge,
                    children: [
                      Positioned.fill(
                        child: Container(
                          padding: const EdgeInsets.all(16),
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: colors.surfaceContainerHighest,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: const Text('Проведите от левого края →'),
                        ),
                      ),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Transform.translate(
                          offset: Offset(_dx, 0),
                          child: Card(
                            margin: const EdgeInsets.all(8),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 20,
                                vertical: 24,
                              ),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    Icons.swipe_right,
                                    color: colors.primary,
                                  ),
                                  const SizedBox(height: 6),
                                  const Text('Карточка'),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
          ),
        ),
        const DemoCaption(
          'Жест начинается в зоне 40 px от левого края; сдвиг больше 80 px закрывает экран.',
        ),
      ],
    );
  }
}
