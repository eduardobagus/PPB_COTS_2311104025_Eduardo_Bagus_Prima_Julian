import '../data/models/task_model.dart';
import '../data/services/task_service.dart';

class TaskController {
  /// Ambil semua task, ubah dari JSON ke model Task
  static Future<List<Task>> fetchTasks() async {
    final data = await TaskService.getTasks(); // ini dari Service
    return data.map<Task>((e) => Task.fromJson(e)).toList();
  }

  /// Tambah task
  static Future<void> createTask({
    required String title,
    required String course,
    required String deadline,
    String note = "",
  }) async {
    await TaskService.addTask({
      "title": title,
      "course": course,
      "deadline": deadline,
      "status": "BERJALAN",
      "note": note,
      "is_done": false,
    });
  }

  /// Toggle status selesai
  static Future<void> toggleDone(Task task) async {
    await TaskService.updateTask(task.id, {
      "is_done": !task.isDone,
      "status": task.isDone ? "BERJALAN" : "SELESAI",
    });
  }

  /// Update catatan task
  static Future<void> updateNote(int id, String note) async {
    await TaskService.updateTask(id, {"note": note});
  }
}
