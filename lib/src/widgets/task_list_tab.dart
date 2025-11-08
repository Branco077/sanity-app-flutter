import 'package:flutter/material.dart';
import '../controllers/home_controller.dart';
import '../widgets/task_tile.dart';
import '../models/task.dart';

class TaskListTab extends StatelessWidget {
  final List<Task> list;
  final HomeController c;
  final String emptyText;
  const TaskListTab({super.key, required this.list, required this.emptyText, required this.c});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    if (list.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.inbox_outlined, size: 64, color: cs.secondary),
            const SizedBox(height: 12),
            Text(emptyText, style: TextStyle(color: cs.onBackground.withOpacity(0.7))),
          ],
        ),
      );
    }

    return ListView.builder(
      physics: const BouncingScrollPhysics(),
      itemCount: list.length,
      itemBuilder: (_, i) {
        final item = list[i];
        return Dismissible(
          key: ValueKey(item.id),
          background: Container(
            color: Colors.red,
            alignment: Alignment.centerLeft,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: const Icon(Icons.delete, color: Colors.white),
          ),
          secondaryBackground: Container(
            color: Colors.red,
            alignment: Alignment.centerRight,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: const Icon(Icons.delete, color: Colors.white),
          ),
          onDismissed: (_) => c.removeTask(item),
          child: TaskTile(task: item, onChanged: () => c.toggleTask(item)),
        );
      },
    );
  }
}
