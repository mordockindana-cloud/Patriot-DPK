import 'package:material_ui/material_ui.dart';

import 'screens/dashboard_screen.dart';

class StandardWidgetsLabApp extends StatelessWidget {
  const StandardWidgetsLabApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Standard Widgets Lab',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFF00695C),
      ),
      home: const DashboardScreen(),
    );
  }
}
