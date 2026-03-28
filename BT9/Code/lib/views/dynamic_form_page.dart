import 'package:flutter/material.dart';

class DynamicPhoneForm extends StatefulWidget {
  const DynamicPhoneForm({super.key});

  @override
  State<DynamicPhoneForm> createState() => _DynamicPhoneFormState();
}

class _DynamicPhoneFormState extends State<DynamicPhoneForm> {
  final List<TextEditingController> _controllers = [TextEditingController()];

  final _formKey = GlobalKey<FormState>();

  void _addPhoneField() {
    setState(() {
      _controllers.add(TextEditingController());
    });
  }

  void _removePhoneField(int index) {
    if (_controllers.length > 1) {
      setState(() {
        _controllers[index].dispose(); 
        _controllers.removeAt(index);
      });
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Phải có ít nhất một số điện thoại!")),
      );
    }
  }

  void _submitAll() {
    if (_formKey.currentState!.validate()) {
      List<String> phoneNumbers = _controllers.map((c) => c.text).toList();
      print("Dữ liệu gửi đi: $phoneNumbers");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Đã gửi ${phoneNumbers.length} số điện thoại")),
      );
    }
  }

  @override
  void dispose() {
    for (var controller in _controllers) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F4F4),
      appBar: AppBar(
        title: const Text("Thêm Số Điện Thoại", style: TextStyle(color: Colors.white)),
        backgroundColor: const Color(0xFF2E8B95),
        actions: const [Padding(padding: EdgeInsets.all(12), child: Icon(Icons.account_circle, color: Colors.white))],
      ),
      body: Form(
        key: _formKey,
        child: Column(
          children: [
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: Text("MSSV: 6451071022", style: TextStyle(fontWeight: FontWeight(600)),)
            ),
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text("Thông tin liên hệ", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ),
            ),

            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: _controllers.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Card(
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      child: Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Số điện thoại ${index + 1}", style: const TextStyle(color: Colors.grey, fontSize: 12)),
                            Row(
                              children: [
                                const Icon(Icons.phone, color: Colors.grey),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: TextFormField(
                                    controller: _controllers[index],
                                    keyboardType: TextInputType.phone,
                                    decoration: const InputDecoration(
                                      hintText: "Nhập số điện thoại",
                                      border: UnderlineInputBorder(),
                                    ),
                                    // Logic Validate riêng từng field
                                    validator: (value) {
                                      if (value == null || value.isEmpty) return "Vui lòng nhập số";
                                      if (value.length < 10) return "Số điện thoại phải có ít nhất 10 chữ số.";
                                      return null;
                                    },
                                  ),
                                ),
                                const SizedBox(width: 8),
                                // Icon check nếu hợp lệ (giả lập đơn giản)
                                const Icon(Icons.check_circle, color: Colors.green),
                                IconButton(
                                  icon: const Icon(Icons.delete, color: Colors.red),
                                  onPressed: () => _removePhoneField(index),
                                ),
                              ],
                            ),
                            if (_controllers[index].text.isNotEmpty && _controllers[index].text.length >= 10)
                              const Text("Valid", style: TextStyle(color: Colors.green, fontSize: 10)),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(16.0),
              child: ElevatedButton.icon(
                onPressed: _addPhoneField,
                icon: const Icon(Icons.add),
                label: const Text("Thêm số điện thoại"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF2E8B95),
                  foregroundColor: Colors.white,
                  minimumSize: const Size(200, 45),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                ),
              ),
            ),

            // Nút Submit Tất Cả
            Padding(
              padding: const EdgeInsets.only(left: 16, right: 16, bottom: 24),
              child: SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: _submitAll,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF208181),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: const Text("Submit Tất Cả", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}