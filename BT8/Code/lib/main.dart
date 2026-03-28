// lib/main.dart
import 'package:flutter/material.dart';
import 'views/multi_step_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'BT8 Multi-step',
      theme: ThemeData(useMaterial3: true, primaryColor: const Color(0xFF3E3D81)),
      home: const MultiStepPage(),
    );
  }
}