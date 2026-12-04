import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';

import 'gen/assets.gen.dart';

part 'app_router.gr.dart';

@RoutePage()
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('codegen_stack')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Assets.images.logo.image(width: 96),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: () => context.router.push(DetailsRoute(id: '42')),              child: const Text('Открыть детали'),
            ),
          ],
        ),
      ),
    );
  }
}

@RoutePage()
class DetailsPage extends StatelessWidget {
  const DetailsPage({super.key, this.id});

  final String? id;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Детали')),
      body: Center(child: Text('id = $id')),
    );
  }
}

@AutoRouterConfig()
class AppRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
        AutoRoute(page: HomeRoute.page, initial: true),
        AutoRoute(page: DetailsRoute.page),
      ];
}
