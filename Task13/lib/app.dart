import 'package:material_ui/material_ui.dart';

import 'screens/dashboard_screen.dart';

class WidgetsLabApp extends StatelessWidget {
  const WidgetsLabApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Widgets Lab',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFF3949AB),
      ),
      home: const DashboardScreen(),
    );
  }
}
