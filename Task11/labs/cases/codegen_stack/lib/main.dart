import 'package:material_ui/material_ui.dart';

import 'app_router.dart';
import 'injection.dart';

void main() {
  configureDependencies();
  runApp(const CodegenApp());
}

class CodegenApp extends StatelessWidget {
  const CodegenApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'codegen_stack',
      theme: ThemeData(colorSchemeSeed: Colors.indigo),
      routerConfig: AppRouter().config(),
    );
  }
}
