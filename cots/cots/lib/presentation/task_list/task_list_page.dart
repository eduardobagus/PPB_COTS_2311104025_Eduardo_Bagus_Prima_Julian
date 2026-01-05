import 'package:flutter/material.dart';
import '../../design_system/colors.dart';
import '../../design_system/typography.dart';
import '../../data/models/task_model.dart';
import '../../controller/task_controller.dart';
import '../task_detail/task_detail_page.dart';
import '../task_add/task_add_page.dart';

class TaskListPage extends StatefulWidget {
  const TaskListPage({super.key});

  @override
  State<TaskListPage> createState() => _TaskListPageState();
}

class _TaskListPageState extends State<TaskListPage> {
  List<Task> tasks = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchData();
  }

  Future<void> _fetchData() async {
    setState(() => isLoading = true);
    final data = await TaskController.fetchTasks();
    setState(() {
      tasks = data;
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text("Daftar Tugas", style: AppTypography.title),
        actions: [
          IconButton(
            icon: const Icon(Icons.add, color: AppColors.primary),
            onPressed: () async {
              await Navigator.push(context, MaterialPageRoute(builder: (_) => const TaskAddPage()));
              _fetchData(); // WAJIB: Ambil data terbaru setelah tambah
            },
          )
        ],
      ),
      body: isLoading 
        ? const Center(child: CircularProgressIndicator())
        : tasks.isEmpty 
          ? const Center(child: Text("Belum ada tugas"))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: tasks.length,
              itemBuilder: (context, index) {
                final t = tasks[index];
                return _buildTaskItem(t);
              },
            ),
    );
  }

  Widget _buildTaskItem(Task t) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        onTap: () async {
          await Navigator.push(context, MaterialPageRoute(builder: (_) => TaskDetailPage(task: t)));
          _fetchData();
        },
        title: Text(t.title, style: AppTypography.section),
        subtitle: Text(t.course),
        trailing: const Icon(Icons.chevron_right),
      ),
    );
  }
}