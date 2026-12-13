import 'package:flutter/material.dart';
import '../models/task.dart';

class DetailScreen extends StatefulWidget {
  const DetailScreen({
    super.key,
    required this.task,
  });

  final Task task;

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  late final AppLifecycleListener _app;

  @override
  void initState() {
    super.initState();

    debugPrint('Detail: initState');

    _app = AppLifecycleListener(
      onPause: () {
        debugPrint('App: paused');
      },
    );
  }

  void _done() {
    Navigator.pop(context, true);
  }

  @override
  void dispose() {
    debugPrint('Detail: dispose');
    _app.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = widget.task;

    return Scaffold(
      appBar: AppBar(
        title: Text('${t.title} · 67103382'),
      ),
      body: Center(
        child: FilledButton(
          onPressed: _done,
          child: const Text('Mark done'),
        ),
      ),
    );
  }
}