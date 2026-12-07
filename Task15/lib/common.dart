import 'dart:async';
import 'package:flutter/material.dart';

class CheckTile extends StatefulWidget {
  final String title;
  final VoidCallback? onDelete;
  const CheckTile(this.title, {super.key, this.onDelete});
  @override
  State<CheckTile> createState() => _CheckTileState();
}

class _CheckTileState extends State<CheckTile> {
  bool c = false;
  @override
  Widget build(BuildContext context) => ListTile(
        leading: Checkbox(value: c, onChanged: (v) => setState(() => c = v!)),
        title: Text(widget.title),
        trailing: widget.onDelete == null
            ? null
            : IconButton(
                icon: const Icon(Icons.delete, color: Colors.red),
                onPressed: widget.onDelete),
      );
}

class Watch extends StatefulWidget {
  final String label;
  final int start;
  const Watch({super.key, this.label = 'Секунд', this.start = 0});
  @override
  State<Watch> createState() => _WatchState();
}

class _WatchState extends State<Watch> {
  int s = 0;
  Timer? t;
  @override
  void initState() {
    super.initState();
    s = widget.start;
    t = Timer.periodic(const Duration(seconds: 1), (_) => setState(() => s++));
  }

  @override
  void dispose() {
    t?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.all(16),
        child: Text('${widget.label}: $s', style: const TextStyle(fontSize: 20)),
      );
}

class Cnt extends StatefulWidget {
  const Cnt({super.key});
  @override
  State<Cnt> createState() => _CntState();
}

class _CntState extends State<Cnt> {
  int n = 0;
  @override
  Widget build(BuildContext context) => ElevatedButton(
      onPressed: () => setState(() => n++), child: Text('Очки: $n'));
}

Offset gp(GlobalKey k) =>
    (k.currentContext!.findRenderObject() as RenderBox).localToGlobal(Offset.zero);

Offset lp(GlobalKey s, GlobalKey k) =>
    (s.currentContext!.findRenderObject() as RenderBox).globalToLocal(gp(k));
