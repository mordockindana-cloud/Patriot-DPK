import 'package:material_ui/material_ui.dart';
import 'package:pub_semver/pub_semver.dart';

class _Case {
  const _Case(this.raw, this.range, this.candidates);

  final String raw;
  final String range;
  final List<String> candidates;
}

class SemverScreen extends StatelessWidget {
  const SemverScreen({super.key});

  static const cases = <_Case>[
    _Case('^1.2.3', '>=1.2.3 <2.0.0', ['1.2.3', '1.9.9', '2.0.0']),
    _Case('^0.2.3', '>=0.2.3 <0.3.0', ['0.2.3', '0.2.9', '0.3.0']),
    _Case('>=1.0.0 <1.5.0', '>=1.0.0 <1.5.0', ['1.0.0', '1.4.9', '1.5.0']),
    _Case('4.6.0', 'ровно 4.6.0', ['4.6.0', '4.6.1']),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('SemVer и категории')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const _SectionTitle('Три секции pubspec.yaml'),
          const _Bullet('dependencies — нужны в релизе'),
          const _Bullet('dev_dependencies — только для сборки и тестов'),
          const _Bullet('dependency_overrides — принудительный выбор версии'),
          const SizedBox(height: 16),
          const _SectionTitle('Разбор диапазонов через pub_semver'),
          for (final item in cases) _CaseCard(item),
        ],
      ),
    );
  }
}

class _CaseCard extends StatelessWidget {
  const _CaseCard(this.item);

  final _Case item;

  @override
  Widget build(BuildContext context) {
    final constraint = VersionConstraint.parse(item.raw);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(item.raw, style: Theme.of(context).textTheme.titleMedium),
            Text('диапазон: ${item.range}', style: Theme.of(context).textTheme.bodySmall),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final version in item.candidates)
                  _VersionChip(constraint.allows(Version.parse(version)), version),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _VersionChip extends StatelessWidget {
  const _VersionChip(this.allowed, this.version);

  final bool allowed;
  final String version;

  @override
  Widget build(BuildContext context) {
    final color = allowed ? Colors.green : Colors.red;
    return Chip(
      backgroundColor: color.withValues(alpha: 0.15),
      side: BorderSide(color: color),
      avatar: Icon(allowed ? Icons.check : Icons.close, size: 16, color: color),
      label: Text(version),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(text, style: Theme.of(context).textTheme.titleLarge),
    );
  }
}

class _Bullet extends StatelessWidget {
  const _Bullet(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('• '),
          Expanded(child: Text(text)),
        ],
      ),
    );
  }
}
