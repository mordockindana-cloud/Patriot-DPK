library;

import 'package:material_ui/material_ui.dart';

class LabBanner extends StatelessWidget {
  const LabBanner({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      color: Theme.of(context).colorScheme.primaryContainer,
      child: Text(text),
    );
  }
}
