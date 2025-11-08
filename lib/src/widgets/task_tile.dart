import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/task.dart';

class TaskTile extends StatelessWidget {
  final Task task;
  final VoidCallback onChanged;

  const TaskTile({super.key, required this.task, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final hasDate = task.dueAt != null;
    final dateText = hasDate ? DateFormat('dd/MM/yyyy HH:mm').format(task.dueAt!) : null;

    return Card(
      elevation: 0,
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: Checkbox(
          value: task.done,
          onChanged: (_) => onChanged(),
          activeColor: cs.primary,
        ),
        title: Text(
          task.title,
          style: TextStyle(
            decoration: task.done ? TextDecoration.lineThrough : null,
            color: task.done ? Colors.grey : cs.onBackground,
            fontWeight: FontWeight.w500,
          ),
        ),
        subtitle: hasDate ? Text(dateText!) : null,
        trailing: Icon(Icons.more_horiz, color: cs.secondary),
      ),
    );
  }
}
