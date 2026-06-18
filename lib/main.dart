import 'package:flutter/material.dart';
import 'dashboard.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Student login',
      theme: ThemeData(
        brightness: Brightness.light,
        primaryColor: const Color(0xFF0D2A57),
        scaffoldBackgroundColor: const Color(0xFFF4F7FB),
      ),
      home: const DashboardScreen(),
    );
  }
}
