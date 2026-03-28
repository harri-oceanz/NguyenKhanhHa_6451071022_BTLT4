import 'package:flutter/material.dart';
import '../models/profile_model.dart';
import '../utils/app_styles.dart';
import '../widgets/avatar_picker.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final _formKey = GlobalKey<FormState>();
  final ProfileModel _model = ProfileModel();
  final String mssv = "MSSV: 6451071022";

  void _showConfirmDialog() {
    if (_formKey.currentState!.validate()) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          backgroundColor: AppStyles.primaryDark,
          title: const Text("Profile Update", style: TextStyle(color: Colors.white)),
          content: const Text("Are you sure you want to save changes?",
              style: TextStyle(color: Colors.white70)),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context),
                child: const Text("Cancel", style: TextStyle(color: Colors.grey))),
            TextButton(onPressed: () => Navigator.pop(context),
                child: const Text("Yes, Save", style: TextStyle(color: Colors.white))),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Profile", style: TextStyle(color: Colors.white)),
        backgroundColor: AppStyles.primaryDark,
        centerTitle: true,
        leading: const Icon(Icons.menu, color: Colors.white),
        actions: const [Padding(padding: EdgeInsets.all(8.0), child: Icon(Icons.account_circle, color: Colors.white))],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              Text(mssv, style: const TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              AvatarPicker(onTap: () {}), // Tích hợp File Picker tương tự bài 5
              const SizedBox(height: 20),

              TextFormField(
                decoration: AppStyles.customInput("Full Name", Icons.person),
                validator: (v) => v!.isEmpty ? "Please enter name" : null,
              ),
              const SizedBox(height: 15),

              TextFormField(
                maxLines: 2,
                decoration: AppStyles.customInput("Bio", Icons.chat_bubble),
                validator: (v) => v!.isEmpty ? "Please enter bio" : null,
              ),
              const SizedBox(height: 15),

              DropdownButtonFormField<String>(
                value: _model.gender,
                decoration: AppStyles.customInput("Gender", Icons.wc),
                items: ['Female', 'Male', 'Other'].map((g) =>
                    DropdownMenuItem(value: g, child: Text(g))).toList(),
                onChanged: (v) => setState(() => _model.gender = v!),
              ),

              const SizedBox(height: 30),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppStyles.buttonGreen,
                  minimumSize: const Size(double.infinity, 45),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                ),
                onPressed: _showConfirmDialog,
                child: const Text("Submit", style: TextStyle(color: Colors.white)),
              ),
              const SizedBox(height: 10),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppStyles.accentGold,
                  minimumSize: const Size(double.infinity, 45),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                ),
                onPressed: () {},
                child: const Text("Cancel", style: TextStyle(color: Colors.white)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}