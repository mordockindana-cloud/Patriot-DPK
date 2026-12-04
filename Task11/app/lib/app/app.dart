import 'package:material_ui/material_ui.dart';

import '../screens/dashboard_screen.dart';

class DependencyApp extends StatelessWidget {
  const DependencyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Dependency Lab',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.indigo),
      home: const DashboardScreen(),
    );
  }
}
