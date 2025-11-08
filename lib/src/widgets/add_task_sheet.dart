import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../controllers/home_controller.dart';

class AddTaskSheet extends StatefulWidget {
  final HomeController controller;
  const AddTaskSheet({super.key, required this.controller});

  @override
  State<AddTaskSheet> createState() => _AddTaskSheetState();
}

class _AddTaskSheetState extends State<AddTaskSheet> {
  @override
  Widget build(BuildContext context) {
    final c = widget.controller;
    final bottom = MediaQuery.of(context).viewInsets.bottom;
    final dueLabel = c.newDueAt == null
        ? 'Sem data'
        : DateFormat('dd/MM/yyyy HH:mm').format(c.newDueAt!);

    return Padding(
      padding: EdgeInsets.fromLTRB(16, 16, 16, 16 + bottom),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text('Nova tarefa',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
          const SizedBox(height: 12),
          TextField(
            controller: c.newTaskCtrl,
            autofocus: true,
            textInputAction: TextInputAction.done,
            onSubmitted: (_) => _save(),
            decoration: const InputDecoration(hintText: 'Título da tarefa'),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => c.pickDueDate(context),
                  icon: const Icon(Icons.schedule),
                  label: Text(dueLabel),
                ),
              ),
              const SizedBox(width: 8),
              FilledButton(onPressed: _save, child: const Text('Salvar')),
            ],
          ),
        ],
      ),
    );
  }

  Future<void> _save() async {
    final c = widget.controller;
    await c.addTask();
    if (mounted) Navigator.of(context).pop();
  }
}
