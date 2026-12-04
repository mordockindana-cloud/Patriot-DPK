import 'package:api_client/api_client.dart';
import 'package:core_utils/core_utils.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_math/my_math.dart';
import 'package:ui_kit/ui_kit.dart';

class SourcesScreen extends StatelessWidget {
  const SourcesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final client = ApiClient(baseUrl: 'https://api.example.dev');
    return Scaffold(
      appBar: AppBar(title: const Text('Источники пакетов')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const InfoTable(
            rows: {
              'pub.dev': 'dio, intl, uuid',
              'path': '../packages/core_utils, my_math, ui_kit, api_client',
              'git': 'см. labs/02_sources/git_branch.yaml',
              'hosted': 'см. labs/02_sources/hosted_artifactory.yaml',
            },
          ),
          const SizedBox(height: 16),
          const SectionTitle('Пакет my_math (path)'),
          InfoTable(
            rows: {
              'gcd(48, 18)': '${gcd(48, 18)}',
              'fib(8)': fib(8).join(', '),
              'isPrime(97)': '${isPrime(97)}',
            },
          ),
          const SizedBox(height: 16),
          const SectionTitle('Пакет core_utils (path)'),
          InfoTable(
            rows: {
              'slugify': slugify('Привет, Flutter World!'),
              'formatBytes': formatBytes(1536),
              'VersionInfo.parse': VersionInfo.parse('2.4.1').toString(),
            },
          ),
          const SizedBox(height: 16),
          const SectionTitle('Пакет api_client (path + dio)'),
          InfoTable(
            rows: {
              'baseUrl': client.baseUrl,
              'timeout': '${client.timeout.inSeconds} c',
            },
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}
