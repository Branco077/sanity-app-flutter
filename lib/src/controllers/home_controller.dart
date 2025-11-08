import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../models/task.dart';
import '../services/task_store.dart';
import '../widgets/add_task_sheet.dart';

class HomeController extends ChangeNotifier {
  final TaskStore store;

  final newTaskCtrl = TextEditingController();
  final searchCtrl = TextEditingController();
  final _uuid = const Uuid();

  List<Task> tasks = [];
  bool loading = true;

  DateTime? newDueAt;   // data/hora da nova tarefa (sheet)
  DateTime? dayFilter;  // dia selecionado no calendário

  HomeController({required this.store}) {
    _init();
  }

  Future<void> _init() async {
    tasks = await store.load();
    loading = false;
    notifyListeners();
  }

  // --------- Datas / filtros ---------
  DateTime dayOnly(DateTime d) => DateTime(d.year, d.month, d.day);

  List<Task> tasksToday() {
    final today = dayOnly(DateTime.now());
    return tasks
        .where((t) => !t.done && t.dueAt != null && dayOnly(t.dueAt!) == today)
        .toList()
      ..sort((a, b) => (a.dueAt ?? DateTime(3000)).compareTo(b.dueAt ?? DateTime(3000)));
  }

  List<Task> tasksDone() {
    return tasks
        .where((t) => t.done)
        .toList()
      ..sort((a, b) => (b.dueAt ?? DateTime(0)).compareTo(a.dueAt ?? DateTime(0)));
  }

  List<Task> tasksByDay(DateTime day) {
    final target = dayOnly(day);
    return tasks
        .where((t) => t.dueAt != null && dayOnly(t.dueAt!) == target)
        .toList()
      ..sort((a, b) => (a.dueAt ?? DateTime(3000)).compareTo(b.dueAt ?? DateTime(3000)));
  }

  Set<DateTime> eventDays() {
    return tasks
        .where((t) => t.dueAt != null)
        .map((t) => dayOnly(t.dueAt!))
        .toSet();
  }

  void setSelectedDay(DateTime? d) {
    dayFilter = d == null ? null : dayOnly(d);
    notifyListeners();
  }

  // --------- CRUD ---------
  Future<void> addTask() async {
    final text = newTaskCtrl.text.trim();
    if (text.isEmpty) return;
    tasks = [...tasks, Task(id: _uuid.v4(), title: text, dueAt: newDueAt)];
    await store.save(tasks);
    newTaskCtrl.clear();
    newDueAt = null;
    notifyListeners();
  }

  Future<void> toggleTask(Task t) async {
    final i = tasks.indexWhere((e) => e.id == t.id);
    if (i < 0) return;
    final updated = t.copyWith(done: !t.done);
    tasks = [...tasks]..[i] = updated;
    await store.save(tasks);
    notifyListeners();
  }

  Future<void> removeTask(Task t) async {
    tasks = tasks.where((e) => e.id != t.id).toList();
    await store.save(tasks);
    notifyListeners();
  }

  // --------- Interações UI ---------
  Future<void> openAddSheet(BuildContext context) async {
    await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => AddTaskSheet(controller: this),
    );
  }

  Future<void> pickDueDate(BuildContext context) async {
    final now = DateTime.now();
    final d = await showDatePicker(
      context: context,
      initialDate: newDueAt ?? now,
      firstDate: DateTime(now.year - 1),
      lastDate: DateTime(now.year + 3),
    );
    if (d == null) return;
    final t = await showTimePicker(
      context: context,
      initialTime: newDueAt != null
          ? TimeOfDay(hour: newDueAt!.hour, minute: newDueAt!.minute)
          : TimeOfDay.now(),
    );
    newDueAt = t == null
        ? DateTime(d.year, d.month, d.day)
        : DateTime(d.year, d.month, d.day, t.hour, t.minute);
    notifyListeners();
  }

  @override
  void dispose() {
    newTaskCtrl.dispose();
    searchCtrl.dispose();
    super.dispose();
  }
}
