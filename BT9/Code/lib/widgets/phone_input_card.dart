import 'package:flutter/material.dart';
import '../utils/validators.dart';

class PhoneInputCard extends StatelessWidget {
  final int index;
  final TextEditingController controller;
  final VoidCallback onDelete;

  const PhoneInputCard({
    super.key,
    required this.index,
    required this.controller,
    required this.onDelete
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Số điện thoại ${index + 1}", style: const TextStyle(fontSize: 12, color: Colors.grey)),
            Row(
              children: [
                const Icon(Icons.phone, color: Colors.grey),
                const SizedBox(width: 10),
                Expanded(
                  child: TextFormField(
                    controller: controller,
                    keyboardType: TextInputType.phone,
                    decoration: const InputDecoration(hintText: "Nhập số điện thoại"),
                    validator: Validators.validatePhone,
                  ),
                ),
                const Icon(Icons.check_circle, color: Colors.green),
                IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  onPressed: onDelete,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}