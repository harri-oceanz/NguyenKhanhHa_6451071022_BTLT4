import 'package:flutter/material.dart';
import '../models/upload_model.dart';
import '../utils/app_styles.dart';
import '../widgets/file_picker_field.dart';
import 'package:file_picker/file_picker.dart';
class UploadPage extends StatefulWidget {
  const UploadPage({super.key});

  @override
  State<UploadPage> createState() => _UploadPageState();
}

class _UploadPageState extends State<UploadPage> {
  final _formKey = GlobalKey<FormState>();
  final UserProfile _profile = UserProfile();
  String? _fileError;
  final String mssv = "MSSV: 6451071022";

  Future<void> _pickFile() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf', 'docx'],
    );

    if (result != null) {
      setState(() {
        _profile.fileName = result.files.single.name;
        _fileError = null;
      });
    }
  }

  void _submitForm() {
    setState(() {
      _fileError = _profile.fileName == null ? "Vui lòng upload CV của bạn!" : null;
    });

    if (_formKey.currentState!.validate() && _fileError == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Nộp hồ sơ thành công!")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Bài 5: Form upload hồ sơ", style: TextStyle(color: Colors.white)),
        backgroundColor: AppStyles.primaryColor,
        leading: const Icon(Icons.menu, color: Colors.white),
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(mssv, style: const TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 20),

              const Text("Họ và tên", style: AppStyles.labelStyle),
              TextFormField(
                decoration: const InputDecoration(hintText: "Nguyen Lan Huong", border: OutlineInputBorder()),
                validator: (value) => value!.isEmpty ? "Vui lòng nhập họ tên" : null,
              ),

              const SizedBox(height: 15),
              const Text("Email", style: AppStyles.labelStyle),
              TextFormField(
                decoration: const InputDecoration(hintText: "lanhuong.nguyen@example.com", border: OutlineInputBorder()),
                validator: (value) => !value!.contains("@") ? "Email không hợp lệ" : null,
              ),

              const SizedBox(height: 15),
              const Text("File Picker", style: AppStyles.labelStyle),
              const Text("CV (Định dạng: PDF, DOCX)", style: TextStyle(fontSize: 12, color: Colors.grey)),
              const SizedBox(height: 5),
              FilePickerField(
                fileName: _profile.fileName,
                onTap: _pickFile,
                errorText: _fileError,
              ),

              const SizedBox(height: 15),
              Row(
                children: [
                  Checkbox(
                    value: _profile.isConfirmed,
                    onChanged: (val) => setState(() => _profile.isConfirmed = val!),
                  ),
                  const Expanded(child: Text("Tôi xác nhận thông tin là chính xác.")),
                ],
              ),

              const SizedBox(height: 30),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppStyles.accentColor,
                  minimumSize: const Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
                ),
                onPressed: _profile.isConfirmed ? _submitForm : null,
                child: const Text("Nộp Hồ Sơ", style: TextStyle(color: Colors.white, fontSize: 16)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}