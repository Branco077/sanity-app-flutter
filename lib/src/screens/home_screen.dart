import 'package:flutter/material.dart';
import '../controllers/home_controller.dart';
import '../services/task_store.dart';
import '../widgets/gradient_fab.dart';
import '../widgets/calendar_tab.dart';
import '../widgets/task_list_tab.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final HomeController c;

  @override
  void initState() {
    super.initState();
    c = HomeController(store: TaskStore());
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: c,
      builder: (_, __) => DefaultTabController(
        length: 3,
        child: Scaffold(
          appBar: AppBar(
            title: const Text('Minhas Tarefas'),
            bottom: const TabBar(
              tabs: [
                Tab(text: 'Hoje'),
                Tab(text: 'Próximos'),
                Tab(text: 'Concluídos'),
              ],
            ),
          ),
         floatingActionButton: GradientFab(onPressed: () => c.openAddSheet(context)),
          body: TabBarView(
            physics: const BouncingScrollPhysics(),
            children: [
              TaskListTab(list: c.tasksToday(), emptyText: 'Nada para hoje', c: c),
              CalendarTab(controller: c),
              TaskListTab(list: c.tasksDone(), emptyText: 'Nada concluído ainda', c: c),
            ],
          ),
        ),
      ),
    );
  }
}
