import 'package:flutter/material.dart';
import '../views/profile_page.dart'; // Import đúng đường dẫn tới trang profile

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp( // BẮT BUỘC PHẢI CÓ WIDGET NÀY Ở NGOÀI CÙNG
      debugShowCheckedModeBanner: false,
      title: 'BT7 Profile',
      theme: ThemeData(
        useMaterial3: true,
        primaryColor: const Color(0xFF1E3939),
      ),
      home: const ProfilePage(), // Đây là nơi gọi trang giao diện của bạn
    );
  }
}