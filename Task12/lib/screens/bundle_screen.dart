import 'package:material_ui/material_ui.dart';

import '../data/asset_repository.dart';
import '../gen/assets.gen.dart';
import '../widgets/lab_widgets.dart';

class BundleScreen extends StatefulWidget {
  const BundleScreen({super.key});

  @override
  State<BundleScreen> createState() => _BundleScreenState();
}

class _BundleData {
  const _BundleData({
    required this.citiesJson,
    required this.citiesCsv,
    required this.faq,
    required this.countries,
    required this.config,
    required this.privacy,
    required this.sampleKb,
    required this.audioKb,
    required this.dbKb,
    required this.zipKb,
  });

  final List<City> citiesJson;
  final List<City> citiesCsv;
  final List<FaqItem> faq;
  final List<Country> countries;
  final ThemeConfig config;
  final String privacy;
  final double sampleKb;
  final double audioKb;
  final double dbKb;
  final double zipKb;
}

class _BundleScreenState extends State<BundleScreen> {
  final AssetRepository _repo = AssetRepository();
  late Future<_BundleData> _future;
  String _query = '';
  String? _contextFaq;
  String? _action;
  bool _busy = false;
  int? _delayMs;

  @override
  void initState() {
    super.initState();
    _future = _load();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_contextFaq != null) return;
    DefaultAssetBundle.of(context)
        .loadString(Assets.data.faq)
        .then((value) {
      if (mounted) setState(() => _contextFaq = '${value.length} символов');
    });
  }

  Future<_BundleData> _load() async {
    final citiesJson = await _repo.loadCities();
    final citiesCsv = await _repo.loadCitiesCsv();
    final faq = await _repo.loadFaq();
    final countries = await _repo.loadCountries();
    final config = await _repo.loadThemeConfig();
    final privacy = await _repo.loadPrivacy();
    final sampleKb = await _repo.byteSize(Assets.binary.sample) / 1024;
    final audioKb = await _repo.byteSize(Assets.audio.click) / 1024;
    final dbKb = await _repo.byteSize(Assets.binary.prepopulated) / 1024;
    final zipKb = await _repo.byteSize(Assets.archive.sounds) / 1024;
    return _BundleData(
      citiesJson: citiesJson,
      citiesCsv: citiesCsv,
      faq: faq,
      countries: countries,
      config: config,
      privacy: privacy,
      sampleKb: sampleKb,
      audioKb: audioKb,
      dbKb: dbKb,
      zipKb: zipKb,
    );
  }

  Future<void> _copyDatabase() async {
    setState(() {
      _busy = true;
      _action = null;
    });
    try {
      final path = await _repo.copyDatabase();
      setState(() => _action = 'Скопировано: $path');
    } catch (error) {
      setState(() => _action = 'Файловая система недоступна: $error');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _unzip() async {
    setState(() {
      _busy = true;
      _action = null;
    });
    try {
      final count = await _repo.unpackSounds();
      setState(() => _action = 'Распаковано файлов: $count');
    } catch (error) {
      final names = await _repo.archiveEntries();
      setState(() => _action =
          'В архиве ${names.length} файла (${names.join(', ')}). '
          'Запись на диск недоступна: ${error.runtimeType}');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _slowRequest() async {
    final watch = Stopwatch()..start();
    final cities = await _repo.fetchCitiesWithDelay();
    watch.stop();
    setState(() => _delayMs = watch.elapsedMilliseconds);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Получено городов: ${cities.length}')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Тема 4 · rootBundle')),
      body: FutureBuilder<_BundleData>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(child: Text('Ошибка чтения ассетов: ${snapshot.error}'));
          }
          final data = snapshot.data;
          if (data == null) {
            return const Center(child: CircularProgressIndicator());
          }
          return _content(data);
        },
      ),
    );
  }

  Widget _content(_BundleData data) {
    final filtered = data.citiesJson
        .where((city) =>
            city.name.toLowerCase().startsWith(_query.toLowerCase()))
        .toList();

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        SectionCard(
          title: 'rootBundle и DefaultAssetBundle',
          subtitle: 'контекстный бандл повышает тестируемость',
          child: Column(
            children: [
              InfoRow('rootBundle', 'используется в AssetRepository'),
              InfoRow('DefaultAssetBundle', _contextFaq ?? 'читаем…'),
              const SizedBox(height: 8),
              const Text(
                'DefaultAssetBundle.of(context) позволяет подменить бандл в '
                'виджет-тестах без изменения кода экрана.',
                style: TextStyle(fontSize: 12, color: Colors.black54),
              ),
            ],
          ),
        ),
        SectionCard(
          title: 'Политика конфиденциальности',
          subtitle: '${data.privacy.length} символов из assets/data/privacy.txt',
          child: SizedBox(
            height: 190,
            child: SingleChildScrollView(
              child: Text(data.privacy, style: const TextStyle(height: 1.45)),
            ),
          ),
        ),
        SectionCard(
          title: 'Города: JSON и CSV',
          subtitle:
              'JSON: ${data.citiesJson.length} · CSV: ${data.citiesCsv.length}',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextField(
                decoration: const InputDecoration(
                  labelText: 'Поиск по первым буквам',
                  prefixIcon: Icon(Icons.search),
                  border: OutlineInputBorder(),
                  isDense: true,
                ),
                onChanged: (value) => setState(() => _query = value),
              ),
              const SizedBox(height: 8),
              Text('Найдено: ${filtered.length}'),
              for (final city in filtered.take(6))
                ListTile(
                  dense: true,
                  contentPadding: EdgeInsets.zero,
                  title: Text(city.name),
                  subtitle: Text(city.region),
                  trailing: Text('${(city.population / 1000).round()} тыс.'),
                ),
            ],
          ),
        ),
        SectionCard(
          title: 'Тема из JSON',
          subtitle: 'палитра читается во время работы',
          child: Row(
            children: [
              _swatch(data.config.primary, 'primary'),
              const SizedBox(width: 12),
              _swatch(data.config.secondary, 'secondary'),
              const SizedBox(width: 12),
              _swatch(data.config.accent, 'accent'),
              const SizedBox(width: 16),
              Expanded(child: Text('Бренд: ${data.config.brand}')),
            ],
          ),
        ),
        SectionCard(
          title: 'Страны и телефонные коды',
          subtitle: '${data.countries.length} записей из countries.json',
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final country in data.countries)
                Chip(
                  avatar: Text(country.flag),
                  label: Text('${country.name} ${country.code}'),
                  visualDensity: VisualDensity.compact,
                ),
            ],
          ),
        ),
        SectionCard(
          title: 'FAQ',
          subtitle: 'ExpansionTile на основе JSON',
          child: Column(
            children: [
              for (final item in data.faq)
                ExpansionTile(
                  tilePadding: EdgeInsets.zero,
                  title: Text(item.question),
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: Text(item.answer),
                      ),
                    ),
                  ],
                ),
            ],
          ),
        ),
        SectionCard(
          title: 'Бинарные ресурсы',
          subtitle: 'rootBundle.load → ByteData',
          child: Column(
            children: [
              InfoRow('sample.bin', '${data.sampleKb.toStringAsFixed(1)} КБ', mono: true),
              InfoRow('click.wav', '${data.audioKb.toStringAsFixed(1)} КБ', mono: true),
              InfoRow('prepopulated.db', '${data.dbKb.toStringAsFixed(1)} КБ', mono: true),
              InfoRow('sounds.zip', '${data.zipKb.toStringAsFixed(1)} КБ', mono: true),
            ],
          ),
        ),
        SectionCard(
          title: 'Копирование БД и распаковка ZIP',
          subtitle: 'assets → внутреннее хранилище',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  FilledButton.icon(
                    onPressed: _busy ? null : _copyDatabase,
                    icon: const Icon(Icons.storage),
                    label: const Text('Скопировать БД'),
                  ),
                  OutlinedButton.icon(
                    onPressed: _busy ? null : _unzip,
                    icon: const Icon(Icons.unarchive),
                    label: const Text('Распаковать ZIP'),
                  ),
                ],
              ),
              if (_action != null) ...[
                const SizedBox(height: 10),
                Text(_action!, style: const TextStyle(fontSize: 12)),
              ],
            ],
          ),
        ),
        SectionCard(
          title: 'Эмулятор задержки API',
          subtitle: 'Future.delayed 500 мс поверх локального JSON',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              OutlinedButton.icon(
                onPressed: _slowRequest,
                icon: const Icon(Icons.timer),
                label: const Text('Запросить города'),
              ),
              if (_delayMs != null)
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text('Ответ за $_delayMs мс'),
                ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _swatch(int color, String label) {
    return Column(
      children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: Color(color),
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        Text(label, style: const TextStyle(fontSize: 10)),
      ],
    );
  }
}
