import 'dart:convert';

import 'package:material_ui/material_ui.dart';

import '../models/product.dart';
import '../models/user.dart';

class CodegenScreen extends StatefulWidget {
  const CodegenScreen({super.key});

  @override
  State<CodegenScreen> createState() => _CodegenScreenState();
}

class _CodegenScreenState extends State<CodegenScreen> {
  final _source = Product(
    id: 1,
    title: 'Coffee',
    price: 4.5,
    createdAt: DateTime.utc(2026, 1, 15, 10, 30),
  );

  late Product _restored = Product.fromJson(_source.toJson());
  late String _json = _pretty(_source.toJson());

  String _pretty(Map<String, dynamic> value) =>
      const JsonEncoder.withIndent('  ').convert(value);

  void _regenerate() {
    setState(() {
      _restored = Product.fromJson(_source.toJson());
      _json = _pretty(_restored.toJson());
    });
  }

  @override
  Widget build(BuildContext context) {
    const user = User(id: 1, name: 'Аня');
    final promoted = user.copyWith(isAdmin: true);

    return Scaffold(
      appBar: AppBar(title: const Text('Кодогенерация')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            'product.g.dart создан build_runner по аннотации @JsonSerializable().',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 12),
          FilledButton.icon(
            onPressed: _regenerate,
            icon: const Icon(Icons.refresh),
            label: const Text('Прогнать fromJson → toJson'),
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: SelectableText(
                _json,
                style: const TextStyle(fontFamily: 'monospace', fontSize: 13),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Восстановлено: ${_restored.title}, ${_restored.price}, '
            '${_restored.createdAt.toIso8601String()}',
            style: Theme.of(context).textTheme.bodySmall,
          ),
          const SizedBox(height: 24),
          Text('Freezed: user.freezed.dart', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('copyWith(isAdmin: true) → isAdmin = ${promoted.isAdmin}'),
                  Text('равенство value-объектов: ${user == const User(id: 1, name: 'Аня')}'),
                  Text('toString: $promoted'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
