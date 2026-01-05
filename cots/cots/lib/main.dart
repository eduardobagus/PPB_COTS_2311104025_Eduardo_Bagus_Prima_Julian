import 'package:flutter/material.dart';
import 'presentation/dashboard/dashboard_page.dart';
import 'design_system/colors.dart'; // Pastikan path ini benar

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      // TAMBAHKAN THEME DI SINI
      theme: ThemeData(
        scaffoldBackgroundColor: AppColors.background, // Menggunakan #F7FBFA 
        primaryColor: AppColors.primary,               // Menggunakan #2F6BFF 
        useMaterial3: true,
      ),
      home: const DashboardPage(),
    );
  }
}