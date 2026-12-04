import 'package:material_ui/material_ui.dart';

import 'screens/dashboard_screen.dart';

class AssetsLabApp extends StatelessWidget {
  const AssetsLabApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Asset Lab',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFF3F51B5),
        fontFamily: 'BrandSans',
      ),
      home: const DashboardScreen(),
    );
  }
}
