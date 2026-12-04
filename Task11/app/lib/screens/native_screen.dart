import 'package:material_ui/material_ui.dart';
import 'package:geolocator/geolocator.dart';

import '../app/platform_info.dart';
import '../data/settings_service.dart';

class NativeScreen extends StatefulWidget {
  const NativeScreen({super.key});

  @override
  State<NativeScreen> createState() => _NativeScreenState();
}

class _NativeScreenState extends State<NativeScreen> {
  final _settings = SettingsService();

  int? _launches;
  String _geoStatus = 'не запрашивалась';

  @override
  void initState() {
    super.initState();
    _settings.incrementLaunches().then((value) {
      if (mounted) setState(() => _launches = value);
    });
  }

  Future<void> _locate() async {
    if (!isMobileNative) {
      setState(() => _geoStatus = 'плагин отключён: платформа $platformLabel');
      return;
    }
    try {
      final serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        setState(() => _geoStatus = 'геолокация выключена в системе');
        return;
      }
      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.deniedForever) {
        setState(() => _geoStatus = 'разрешение запрещено навсегда');
        return;
      }
      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(accuracy: LocationAccuracy.low),
      );
      setState(
        () => _geoStatus =
            '${position.latitude.toStringAsFixed(4)}, ${position.longitude.toStringAsFixed(4)}',
      );
    } catch (error) {
      setState(() => _geoStatus = 'ошибка: $error');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Нативные плагины')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: ListTile(
              leading: const Icon(Icons.storage),
              title: const Text('shared_preferences'),
              subtitle: Text('запусков приложения: ${_launches ?? '...'}'),
            ),
          ),
          Card(
            child: ListTile(
              leading: const Icon(Icons.my_location),
              title: const Text('geolocator'),
              subtitle: Text(_geoStatus),
              trailing: FilledButton(
                onPressed: _locate,
                child: const Text('Запросить'),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Платформа: $platformLabel. Проверка kIsWeb / isMobileNative '
            'не даёт вызвать нативный метод там, где плагина нет.',
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}
