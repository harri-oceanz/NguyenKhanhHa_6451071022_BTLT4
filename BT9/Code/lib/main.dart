import 'package:demo_bt9/widgets/phone_input_card.dart';
import 'package:flutter/material.dart';
import 'views/dynamic_form_page.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.teal),
      home: const DynamicPhoneForm(),
    );
  }
}