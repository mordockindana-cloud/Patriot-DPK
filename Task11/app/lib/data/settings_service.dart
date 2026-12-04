import 'package:shared_preferences/shared_preferences.dart';

class SettingsService {
  static const _launchesKey = 'launch_count';

  Future<int> incrementLaunches() async {
    final prefs = await SharedPreferences.getInstance();
    final next = (prefs.getInt(_launchesKey) ?? 0) + 1;
    await prefs.setInt(_launchesKey, next);
    return next;
  }

  Future<void> reset() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_launchesKey);
  }
}
