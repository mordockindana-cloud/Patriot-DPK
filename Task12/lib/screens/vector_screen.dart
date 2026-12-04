import 'package:flutter_svg/flutter_svg.dart';
import 'package:lottie/lottie.dart';
import 'package:material_ui/material_ui.dart';

import '../gen/assets.gen.dart';
import '../widgets/lab_widgets.dart';

class VectorScreen extends StatefulWidget {
  const VectorScreen({super.key});

  @override
  State<VectorScreen> createState() => _VectorScreenState();
}

class _VectorScreenState extends State<VectorScreen>
    with TickerProviderStateMixin {
  late final AnimationController _success;
  late final AnimationController _demo;
  bool _repeat = true;
  bool _loading = false;
  bool _showSuccess = false;
  bool _mono = false;
  int _status = 0;

  @override
  void initState() {
    super.initState();
    _success = AnimationController(vsync: this);
    _demo = AnimationController(vsync: this)
      ..addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _success.dispose();
    _demo.dispose();
    super.dispose();
  }

  Future<void> _placeOrder() async {
    setState(() => _loading = true);
    await Future<void>.delayed(const Duration(milliseconds: 1500));
    if (!mounted) return;
    setState(() {
      _loading = false;
      _showSuccess = true;
    });
    _success
      ..reset()
      ..forward();
  }

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final logoColor = _mono
        ? (dark ? Colors.black : Colors.white)
        : Theme.of(context).colorScheme.primary;

    return Scaffold(
      appBar: AppBar(title: const Text('Тема 2 · SVG и Lottie')),
      body: Stack(
        children: [
          ListView(
            padding: const EdgeInsets.all(16),
            children: [
              SectionCard(
                title: 'Векторный логотип',
                subtitle: 'flutter_svg + динамическая перекраска',
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: _mono ? Colors.indigo : Colors.transparent,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: SvgPicture.asset(Assets.icons.logo.path,
                        width: 72,
                        height: 72,
                        colorFilter: ColorFilter.mode(logoColor, BlendMode.srcIn),
                        semanticsLabel: 'Логотип Asset Lab',
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Один SVG масштабируется без потерь.'),
                          SwitchListTile(
                            contentPadding: EdgeInsets.zero,
                            title: const Text('Перекрасить через ColorFilter'),
                            value: _mono,
                            onChanged: (value) => setState(() => _mono = value),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SectionCard(
                title: 'SVG-схема торгового зала',
                subtitle: 'векторная инфографика из assets/icons/map.svg',
                child: InteractiveViewer(
                  maxScale: 3,
                  child: SvgPicture.asset(Assets.icons.map.path, height: 190),
                ),
              ),
              SectionCard(
                title: 'Сетка бейджей-наград',
                subtitle: 'заблокированные — монохром и прозрачность',
                child: GridView.count(
                  crossAxisCount: 3,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  mainAxisSpacing: 8,
                  crossAxisSpacing: 8,
                  children: [
                    for (var i = 0; i < 6; i++)
                      _badge(i, unlocked: i < 3),
                  ],
                ),
              ),
              SectionCard(
                title: 'Lottie-анимация',
                subtitle: 'контроллер, повтор и ручной прогресс',
                child: Column(
                  children: [
                    SizedBox(
                      height: 150,
                      child: Lottie.asset(
                        Assets.animations.orderSuccess,
                        controller: _demo,
                        repeat: _repeat,
                        onLoaded: (composition) {
                          _demo.duration = composition.duration;
                          if (_repeat) {
                            _demo.repeat();
                          } else {
                            _demo.forward();
                          }
                        },
                      ),
                    ),
                    Row(
                      children: [
                        IconButton(
                          onPressed: () => _demo.forward(from: 0),
                          icon: const Icon(Icons.play_arrow),
                        ),
                        IconButton(
                          onPressed: () => _demo.stop(),
                          icon: const Icon(Icons.stop),
                        ),
                        FilterChip(
                          label: const Text('Повтор'),
                          selected: _repeat,
                          onSelected: (value) {
                            setState(() => _repeat = value);
                            if (value) {
                              _demo.repeat();
                            }
                          },
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Slider(
                            value: _demo.value,
                            onChanged: (value) => _demo.value = value,
                          ),
                        ),
                      ],
                    ),
                    Text('progress: ${(_demo.value * 100).round()}%'),
                  ],
                ),
              ),
              SectionCard(
                title: 'Статусы доставки',
                subtitle: 'переключение анимаций по состоянию заказа',
                child: Column(
                  children: [
                    SegmentedButton<int>(
                      segments: const [
                        ButtonSegment(value: 0, label: Text('Готовится')),
                        ButtonSegment(value: 1, label: Text('В пути')),
                        ButtonSegment(value: 2, label: Text('Доставлен')),
                      ],
                      selected: {_status},
                      onSelectionChanged: (value) {
                        setState(() => _status = value.first);
                        if (_status == 2) {
                          _success
                            ..reset()
                            ..forward();
                        }
                      },
                    ),
                    const SizedBox(height: 8),
                    SizedBox(
                      height: 110,
                      child: _status == 2
                          ? Lottie.asset(
                              Assets.animations.orderSuccess,
                              controller: _success,
                              onLoaded: (composition) =>
                                  _success.duration = composition.duration,
                            )
                          : Lottie.asset(Assets.animations.loading, repeat: true),
                    ),
                  ],
                ),
              ),
              SectionCard(
                title: 'Кнопка с Lottie-спиннером',
                subtitle: 'текст заменяется анимацией на время запроса',
                child: SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: _loading ? null : _placeOrder,
                    child: _loading
                        ? Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              SizedBox(
                                width: 24,
                                height: 24,
                                child: Lottie.asset(
                                  Assets.animations.loading,
                                  repeat: true,
                                ),
                              ),
                              const SizedBox(width: 8),
                              const Text('Оформляем…'),
                            ],
                          )
                        : const Text('Оформить заказ'),
                  ),
                ),
              ),
            ],
          ),
          if (_showSuccess)
            Positioned.fill(
              child: Container(
                color: Colors.black54,
                alignment: Alignment.center,
                child: Card(
                  margin: const EdgeInsets.all(32),
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SizedBox(
                          height: 150,
                          child: Lottie.asset(
                            Assets.animations.orderSuccess,
                            controller: _success,
                            onLoaded: (composition) =>
                                _success.duration = composition.duration,
                          ),
                        ),
                        Text('Заказ оформлен',
                            style: Theme.of(context).textTheme.titleLarge),
                        const SizedBox(height: 12),
                        FilledButton(
                          onPressed: () => setState(() => _showSuccess = false),
                          child: const Text('Закрыть'),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _badge(int index, {required bool unlocked}) {
    final badge = SvgPicture.asset(Assets.icons.badge.path, height: 56);
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          unlocked
              ? badge
              : ColorFiltered(
                  colorFilter:
                      const ColorFilter.mode(Colors.grey, BlendMode.saturation),
                  child: Opacity(opacity: 0.45, child: badge),
                ),
          const SizedBox(height: 4),
          Text(
            unlocked ? 'Награда ${index + 1}' : 'Закрыто',
            style: const TextStyle(fontSize: 11),
          ),
        ],
      ),
    );
  }
}
