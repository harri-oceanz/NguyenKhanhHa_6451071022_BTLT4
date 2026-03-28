import 'package:flutter/material.dart';
import '../utils/validator.dart';
import '../widgets/custom_textfield.dart';

class RegisterView extends StatefulWidget {
  @override
  _RegisterViewState createState() => _RegisterViewState();
}

class _RegisterViewState extends State<RegisterView> {
  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passController = TextEditingController();

  bool isChecked = false;
  bool isValid = false;

  void validateForm() {
    setState(() {
      isValid = _formKey.currentState?.validate() == true && isChecked;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Đăng ký tài khoản", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Colors.teal,
      ),
      body: SingleChildScrollView(
       child: Padding(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          onChanged: validateForm,
          child: Column(
            children: [
              Text("MSSV: 6451071022", style: TextStyle(fontSize: 16)),
              SizedBox(height: 20),
              CircleAvatar(
                radius: 50,
                child: Icon(Icons.person, size: 50),
              ),
              SizedBox(height: 10),
              Text("Account Circle"),
              SizedBox(height: 20),
              CustomTextField(
                label: "Họ và tên",
                controller: nameController,
                validator: Validator.validateName,
              ),
              SizedBox(height: 10),

              CustomTextField(
                label: "Email",
                controller: emailController,
                validator: Validator.validateEmail,
              ),
              SizedBox(height: 10),

              CustomTextField(
                label: "Mật khẩu",
                controller: passController,
                validator: Validator.validatePassword,
                obscure: true,
              ),
              SizedBox(height: 10),

              Row(
                children: [
                  Checkbox(
                    value: isChecked,
                    onChanged: (value) {
                      setState(() {
                        isChecked = value!;
                      });
                      validateForm();
                    },
                  ),
                  Expanded(
                    child: Text("Tôi đồng ý với điều khoản & chính sách"),
                  )
                ],
              ),

              SizedBox(height: 20),

              ElevatedButton(
                onPressed: isValid
                    ? () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Đăng ký thành công")),
                  );
                }
                    : null,
                child: Text("Đăng ký", style: TextStyle(color: Colors.white, fontWeight: FontWeight(600), fontSize: 20)),
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(double.infinity, 50),
                  backgroundColor: Colors.orange,
                ),
              )
            ],
          ),
        ),
      ),
    ),
    );
  }
}