import 'package:flutter/material.dart';
import '../../design_system/colors.dart';
import '../../design_system/typography.dart';
import '../../data/models/task_model.dart';
import '../../controller/task_controller.dart';

class TaskDetailPage extends StatefulWidget {
  final Task task;
  const TaskDetailPage({super.key, required this.task});

  @override
  State<TaskDetailPage> createState() => _TaskDetailPageState();
}

class _TaskDetailPageState extends State<TaskDetailPage> {
  late bool isDone;

  @override
  void initState() {
    super.initState();
    isDone = widget.task.isDone;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text("Detail Tugas", style: AppTypography.title),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [TextButton(onPressed: () {}, child: const Text("Edit"))],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(12), border: Border.all(color: AppColors.border)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Judul Tugas", style: AppTypography.caption),
                  Text(widget.task.title, style: AppTypography.section),
                  const SizedBox(height: 12),
                  Text("Mata Kuliah", style: AppTypography.caption),
                  Text(widget.task.course, style: AppTypography.body),
                  const SizedBox(height: 12),
                  Text("Status", style: AppTypography.caption),
                  const SizedBox(height: 4),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(color: isDone ? Colors.green : AppColors.primary, borderRadius: BorderRadius.circular(20)),
                    child: Text(isDone ? "SELESAI" : "BERJALAN", style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Text("Penyelesaian", style: AppTypography.section),
            const SizedBox(height: 8),
            CheckboxListTile(
              title: const Text("Tugas sudah selesai"),
              value: isDone,
              onChanged: (val) async {
                await TaskController.toggleDone(widget.task);
                setState(() => isDone = val!);
              },
            ),
            const SizedBox(height: 24),
            Text("Catatan", style: AppTypography.section),
            const SizedBox(height: 8),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(12), border: Border.all(color: AppColors.border)),
              child: Text(widget.task.note.isEmpty ? "Tidak ada catatan." : widget.task.note),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary, minimumSize: const Size.fromHeight(48)),
          onPressed: () => Navigator.pop(context),
          child: const Text("Simpan Perubahan", style: TextStyle(color: Colors.white)),
        ),
      ),
    );
  }
}