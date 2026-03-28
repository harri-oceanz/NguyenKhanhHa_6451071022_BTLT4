import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  final String label;
  final bool isPassword;
  final bool obscureText;
  final VoidCallback? onToggle;
  final Function(String) onChanged;
  final String? errorText;
  final String? hintText;

  const CustomTextField({
    super.key,
    required this.label,
    this.isPassword = false,
    this.obscureText = false,
    this.onToggle,
    required this.onChanged,
    this.errorText,
    this.hintText,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: Colors.grey, fontSize: 18)),
        TextField(
          obscureText: obscureText,
          onChanged: onChanged,
          decoration: InputDecoration(
            hintText: hintText,
            suffixIcon: isPassword
                ? IconButton(
              icon: Icon(obscureText ? Icons.visibility_off : Icons.visibility),
              onPressed: onToggle,
            )
                : null,
            errorText: errorText,
            focusedErrorBorder: const UnderlineInputBorder(borderSide: BorderSide(color: Colors.red)),
          ),
        ),
        const SizedBox(height: 15),
      ],
    );
  }
}