import 'package:flutter/material.dart';
import '../../design_system/colors.dart';
import '../../design_system/typography.dart';
import '../../design_system/spacing.dart';
import '../task_list/task_list_page.dart';
import '../task_add/task_add_page.dart';
import '../task_detail/task_detail_page.dart';
import '../../data/models/task_model.dart';
import '../../controller/task_controller.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  // Inisialisasi dengan list kosong agar tidak error isEmpty/null
  List<Task> nearestTasks = [];
  int totalTasks = 0;
  int completedTasks = 0;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadDashboardData();
  }

  Future<void> _loadDashboardData() async {
    setState(() => isLoading = true);
    try {
      final tasks = await TaskController.fetchTasks();
      setState(() {
        nearestTasks = tasks;
        totalTasks = tasks.length;
        completedTasks = tasks.where((t) => t.isDone).length;
        isLoading = false;
      });
    } catch (e) {
      debugPrint("Error load data: $e");
      setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC), // Warna background soft dari desain
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text("Tugas Besar", style: AppTypography.title.copyWith(fontSize: 24)),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: TextButton(
              onPressed: () async {
                await Navigator.push(context, MaterialPageRoute(builder: (_) => const TaskListPage()));
                _loadDashboardData();
              },
              child: const Text("Daftar Tugas", 
                style: TextStyle(color: Color(0xFF4376FE), fontWeight: FontWeight.w600)),
            ),
          )
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _loadDashboardData,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // STATS CARD (SCREEN 1)
              Row(
                children: [
                  _buildStatCard("Total Tugas", "$totalTasks"),
                  const SizedBox(width: 16),
                  _buildStatCard("Selesai", "$completedTasks"),
                ],
              ),
              const SizedBox(height: 32),
              
              Text("Tugas Terdekat", 
                style: AppTypography.section.copyWith(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),

              if (isLoading)
                const Center(child: Padding(
                  padding: EdgeInsets.all(20),
                  child: CircularProgressIndicator(),
                ))
              else if (nearestTasks.isEmpty)
                const Center(child: Text("Belum ada tugas ditambahkan"))
              else
                ...nearestTasks.take(3).map((task) => _buildTaskCard(context, task)).toList(),
            ],
          ),
        ),
      ),
      // FLOATING ACTION BUTTON (STYLE TAMBAH TUGAS SCREEN 1)
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(20),
        color: Colors.white,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF4376FE),
            minimumSize: const Size.fromHeight(54),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            elevation: 0,
          ),
          onPressed: () async {
            await Navigator.push(context, MaterialPageRoute(builder: (_) => const TaskAddPage()));
            _loadDashboardData();
          },
          child: const Text("Tambah Tugas", 
            style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
        ),
      ),
    );
  }

  Widget _buildStatCard(String label, String value) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFFE2E8F0)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: AppTypography.caption.copyWith(color: Colors.grey[500])),
            const SizedBox(height: 4),
            Text(value, style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }

  Widget _buildTaskCard(BuildContext context, Task task) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: InkWell(
        onTap: () async {
          await Navigator.push(context, MaterialPageRoute(builder: (_) => TaskDetailPage(task: task)));
          _loadDashboardData();
        },
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(task.title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 4),
                    Text(task.course, style: TextStyle(color: Colors.grey[600], fontSize: 14)),
                    const SizedBox(height: 4),
                    Text("Deadline: ${task.deadline}", 
                      style: TextStyle(color: Colors.grey[500], fontSize: 12)),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: task.isDone 
                      ? const Color(0xFFE8F5E9) 
                      : const Color(0xFFE3F2FD),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  task.status.toUpperCase(),
                  style: TextStyle(
                    color: task.isDone ? Colors.green[700] : const Color(0xFF4376FE),
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              const Icon(Icons.chevron_right, color: Colors.grey),
            ],
          ),
        ),
      ),
    );
  }
}