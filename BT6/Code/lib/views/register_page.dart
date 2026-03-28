import 'package:flutter/material.dart';
import '../models/register_model.dart';
import '../utils/app_styles.dart';
import '../widgets/custom_text_field.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final String mssv = "MSSV: 6451071022";
  final RegisterModel _model = RegisterModel();

  bool _obscurePass = true;
  bool _obscureConfirm = true;

  // Logic kiểm tra độ mạnh mật khẩu
  String? get _passwordError {
    if (_model.password.isEmpty) return null;
    if (_model.password.length < 6) return "Mật khẩu quá ngắn";
    if (!RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(_model.password)) {
      return "Hơi yếu, hãy thêm ký tự đặc biệt";
    }
    return null;
  }

  // Logic kiểm tra khớp mật khẩu
  String? get _confirmError {
    if (_model.confirmPassword.isEmpty) return null;
    if (_model.confirmPassword != _model.password) {
      return "Mật khẩu xác nhận chưa khớp";
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Form Đăng ký Tài khoản Nâng cao", style: TextStyle(color: Colors.white, fontSize: 22)),
        backgroundColor: AppStyles.primaryColor,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(25),
        child: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(mssv, style: const TextStyle(color: Colors.blue, fontSize: 20, fontWeight: FontWeight(600))),
              const SizedBox(height: 10),
              const Text("Đăng ký Tài khoản", style: TextStyle(fontSize: 28, fontWeight: FontWeight(700),)),
              const SizedBox(height: 30),

              CustomTextField(
                label: "Họ tên",
                onChanged: (v) => setState(() => _model.fullName = v),

              ),

              CustomTextField(
                label: "Email",
                onChanged: (v) => setState(() => _model.email = v),
              ),

              CustomTextField(
                label: "Mật khẩu",
                isPassword: true,
                obscureText: _obscurePass,
                onToggle: () => setState(() => _obscurePass = !_obscurePass),
                onChanged: (v) => setState(() => _model.password = v),
                errorText: _passwordError,
              ),

              CustomTextField(
                label: "Xác nhận mật khẩu",
                isPassword: true,
                obscureText: _obscureConfirm,
                onToggle: () => setState(() => _obscureConfirm = !_obscureConfirm),
                onChanged: (v) => setState(() => _model.confirmPassword = v),
                errorText: _confirmError,
              ),

              const SizedBox(height: 20),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppStyles.buttonColor,
                  minimumSize: const Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
                ),
                onPressed: (_passwordError == null && _confirmError == null && _model.password.isNotEmpty)
                    ? () { /* Xử lý đăng ký */ }
                    : null,
                child: const Text("Đăng ký", style: TextStyle(color: Colors.white)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
