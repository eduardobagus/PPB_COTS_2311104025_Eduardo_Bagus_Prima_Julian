import 'package:flutter/material.dart';
import '../../design_system/colors.dart';
import '../../design_system/typography.dart';
import '../../controller/task_controller.dart';

class TaskAddPage extends StatefulWidget {
  const TaskAddPage({super.key});

  @override
  State<TaskAddPage> createState() => _TaskAddPageState();
}

class _TaskAddPageState extends State<TaskAddPage> {
  final _titleCtrl = TextEditingController();
  final _noteCtrl = TextEditingController();
  
  // State untuk input tambahan sesuai desain SCREEN 4
  String? selectedCourse;
  DateTime? selectedDate;
  bool isDone = false;

  // List Mata Kuliah Dummy
  final List<String> courses = [
    "Pemrograman Lanjut",
    "Rekayasa Perangkat Lunak",
    "Metodologi Penelitian",
    "UI Engineering",
    "Supply Chain"
  ];

  // Fungsi untuk memilih tanggal
  Future<void> _pickDate() async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() => selectedDate = picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.text),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text("Tambah Tugas", style: AppTypography.title),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. Judul Tugas (SCREEN 4)
            _label("Judul Tugas"),
            TextField(
              controller: _titleCtrl,
              decoration: InputDecoration(
                hintText: "Masukkan judul tugas",
                errorText: _titleCtrl.text.isEmpty ? "Judul tugas wajib diisi" : null, // Sesuai desain merah di gambar
                fillColor: AppColors.surface,
                filled: true,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
              ),
              onChanged: (_) => setState(() {}),
            ),
            const SizedBox(height: 16),

            // 2. Dropdown Mata Kuliah (SCREEN 4)
            _label("Mata Kuliah"),
            DropdownButtonFormField<String>(
              value: selectedCourse,
              hint: const Text("Pilih mata kuliah"),
              decoration: InputDecoration(
                fillColor: AppColors.surface,
                filled: true,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
              ),
              items: courses.map((c) => DropdownMenuItem(value: c, child: Text(c))).toList(),
              onChanged: (val) => setState(() => selectedCourse = val),
            ),
            const SizedBox(height: 16),

            // 3. Deadline / Pilih Tanggal (SCREEN 4)
            _label("Deadline"),
            InkWell(
              onTap: _pickDate,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      selectedDate == null 
                          ? "Pilih tanggal" 
                          : "${selectedDate!.day} Jan ${selectedDate!.year}",
                      style: TextStyle(color: selectedDate == null ? Colors.grey : AppColors.text),
                    ),
                    const Icon(Icons.calendar_today_outlined, size: 20, color: Colors.grey),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // 4. Checkbox Tugas Selesai (SCREEN 4)
            Row(
              children: [
                Checkbox(
                  value: isDone,
                  onChanged: (val) => setState(() => isDone = val!),
                  activeColor: AppColors.primary,
                ),
                const Text("Tugas sudah selesai"),
              ],
            ),
            const SizedBox(height: 16),

            // 5. Catatan (SCREEN 4)
            _label("Catatan"),
            TextField(
              controller: _noteCtrl,
              maxLines: 4,
              decoration: InputDecoration(
                hintText: "Catatan tambahan (opsional)",
                fillColor: AppColors.surface,
                filled: true,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Expanded(
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size.fromHeight(48),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: () => Navigator.pop(context),
                child: const Text("Batal"),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: _titleCtrl.text.isEmpty ? Colors.grey[300] : AppColors.primary,
                  minimumSize: const Size.fromHeight(48),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: _titleCtrl.text.isEmpty ? null : () async {
                  // Kirim ke API melalui Controller
                  await TaskController.createTask(
                    title: _titleCtrl.text,
                    course: selectedCourse ?? "Umum",
                    deadline: selectedDate != null 
                        ? "${selectedDate!.day} Jan ${selectedDate!.year}" 
                        : "No Deadline",
                    note: _noteCtrl.text,
                  );
                  
                  if (mounted) Navigator.pop(context);
                },
                child: Text(
                  "Simpan", 
                  style: TextStyle(color: _titleCtrl.text.isEmpty ? Colors.grey : Colors.white)
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _label(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(text, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
    );
  }
}