import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

class LicensesScreen extends StatefulWidget {
  const LicensesScreen({super.key});

  @override
  State<LicensesScreen> createState() => _LicensesScreenState();
}

class _LicensesScreenState extends State<LicensesScreen> {
  @override
  void initState() {
    super.initState();
    LicenseRegistry.addLicense(() async* {
      yield const LicenseEntryWithLineBreaks(
        ['lab_assets'],
        'Учебный ассет. Распространяется по лицензии MIT.',
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Лицензии зависимостей')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'showLicensePage собирает лицензии всех пакетов из графа зависимостей '
            'и добавляет кастомные записи из LicenseRegistry.',
          ),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: () => showLicensePage(
              context: context,
              applicationName: 'Dependency Lab',
              applicationVersion: '1.0.0+1',
            ),
            icon: const Icon(Icons.gavel),
            label: const Text('Открыть экран лицензий'),
          ),
        ],
      ),
    );
  }
}
