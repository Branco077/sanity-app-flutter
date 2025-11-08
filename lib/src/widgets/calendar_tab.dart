import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:table_calendar/table_calendar.dart';
import '../controllers/home_controller.dart';
import '../widgets/task_list_tab.dart';
import '../models/task.dart';

class CalendarTab extends StatefulWidget {
  final HomeController controller;
  const CalendarTab({super.key, required this.controller});

  @override
  State<CalendarTab> createState() => _CalendarTabState();
}

class _CalendarTabState extends State<CalendarTab> {
  late DateTime focused;
  DateTime? selected;

  @override
  void initState() {
    super.initState();
    focused = DateTime.now();
  }

  @override
  Widget build(BuildContext context) {
    final c = widget.controller;
    final dayOnly = c.dayOnly;
    final selectedDay = selected ?? c.dayFilter;
    final tasks = selectedDay == null ? <Task>[] : c.tasksByDay(selectedDay);
    final events = c.eventDays();

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(12, 12, 12, 0),
          child: TableCalendar(
            firstDay: DateTime.now().subtract(const Duration(days: 365)),
            lastDay: DateTime.now().add(const Duration(days: 365 * 3)),
            focusedDay: focused,
            selectedDayPredicate: (d) => selectedDay != null && dayOnly(d) == dayOnly(selectedDay),
            calendarFormat: CalendarFormat.month,
            onDaySelected: (sel, foc) {
              setState(() {
                selected = dayOnly(sel);
                focused = foc;
              });
              c.setSelectedDay(sel);
            },
            eventLoader: (day) => events.contains(dayOnly(day)) ? ['•'] : const [],
            headerStyle: const HeaderStyle(formatButtonVisible: false, titleCentered: true),
            calendarStyle: const CalendarStyle(
              todayDecoration: BoxDecoration(color: Color(0xFFC4B5FD), shape: BoxShape.circle),
              selectedDecoration: BoxDecoration(color: Color(0xFF8B5CF6), shape: BoxShape.circle),
              markerDecoration: BoxDecoration(color: Color(0xFF8B5CF6), shape: BoxShape.circle),
              markersAlignment: Alignment.bottomCenter,
            ),
          ),
        ),
        const SizedBox(height: 8),
        Expanded(
          child: selectedDay == null
              ? const Center(child: Text('Selecione um dia'))
              : TaskListTab(
                  list: tasks,
                  c: c,
                  emptyText:
                      'Sem tarefas em ${DateFormat('dd/MM').format(selectedDay)}',
                ),
        ),
      ],
    );
  }
}
