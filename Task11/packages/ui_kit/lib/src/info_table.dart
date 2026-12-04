import 'package:material_ui/material_ui.dart';

class InfoTable extends StatelessWidget {
  const InfoTable({super.key, required this.rows});

  final Map<String, String> rows;

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.bodyMedium;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            for (final entry in rows.entries)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: 120,
                      child: Text(
                        entry.key,
                        style: style?.copyWith(fontWeight: FontWeight.w600),
                      ),
                    ),
                    Expanded(child: Text(entry.value, style: style)),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
