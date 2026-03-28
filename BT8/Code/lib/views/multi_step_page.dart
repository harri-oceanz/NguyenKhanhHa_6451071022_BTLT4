import 'package:flutter/material.dart';
import '../models/stepper_model.dart';

class MultiStepPage extends StatefulWidget {
  const MultiStepPage({super.key});

  @override
  State<MultiStepPage> createState() => _MultiStepPageState();
}

class _MultiStepPageState extends State<MultiStepPage> {
  final String mssv = "MSSV: 6451071022"; //
  int _currentStep = 0;
  final MultiStepModel _data = MultiStepModel();
  final _formKey = GlobalKey<FormState>();

  // Dữ liệu mẫu cho Dropdown
  final List<String> _cities = ["Hà Nội", "TP. Hồ Chí Minh", "Đà Nẵng"];
  final List<String> _districts = ["Quận Ba Đình", "Quận 1", "Quận Hải Châu"];
  final List<String> _wards = ["Phường Phúc Xá", "Phường Bến Nghé", "Phường Thạch Thang"];

  bool _isValidEmail(String email) => RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email);
  bool _isValidPhone(String phone) => phone.length >= 10 && RegExp(r'^[0-9+() ]+$').hasMatch(phone);

  void _onStepContinue() {
    if (_currentStep == 0) {
      if (_formKey.currentState!.validate() && _data.isAddressComplete) {
        setState(() => _currentStep++);
      }
    } else if (_currentStep < 2) {
      setState(() => _currentStep++);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Complete Profile", style: TextStyle(color: Colors.white, fontSize: 18)),
        backgroundColor: const Color(0xFF3E3D81), //
        leading: const Icon(Icons.arrow_back, color: Colors.white),
        actions: [TextButton(onPressed: () {}, child: const Text("Cancel", style: TextStyle(color: Colors.white)))],
      ),
      body: Form(
        key: _formKey,
        child: Column(
          children: [
            Container(
              width: double.infinity, padding: const EdgeInsets.all(8), color: Colors.grey[100],
              child: Text(mssv, textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.bold)),
            ),
            Expanded(
              child: Stepper(
                type: StepperType.horizontal,
                currentStep: _currentStep,
                onStepContinue: _onStepContinue,
                onStepCancel: () => _currentStep > 0 ? setState(() => _currentStep--) : null,
                controlsBuilder: (context, details) => _buildCustomControls(details),
                steps: [
                  Step(
                    isActive: _currentStep >= 0,
                    state: _currentStep > 0 ? StepState.complete : StepState.indexed,
                    title: const Text("Info", style: TextStyle(fontSize: 10)), // Rút gọn nhãn để tránh tràn
                    content: _buildPersonalInfoContent(),
                  ),
                  Step(
                    isActive: _currentStep >= 1,
                    state: _currentStep > 1 ? StepState.complete : StepState.indexed,
                    title: const Text("Pref", style: TextStyle(fontSize: 10)),
                    content: const SizedBox(height: 100, child: Center(child: Text("Cài đặt sở thích"))),
                  ),
                  Step(
                    isActive: _currentStep >= 2,
                    title: const Text("Confirm", style: TextStyle(fontSize: 10)),
                    content: const SizedBox(height: 100, child: Center(child: Text("Xác nhận thông tin"))),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPersonalInfoContent() {
    return Column(
      children: [
        const CircleAvatar(radius: 45, backgroundImage: NetworkImage('https://i.pravatar.cc/150?img=32')),
        const SizedBox(height: 20),
        _buildValidatedField("Full Name", _data.fullName, (v) => setState(() => _data.fullName = v), _data.fullName.isNotEmpty),
        const SizedBox(height: 15),
        _buildValidatedField("Email Address", _data.email, (v) => setState(() => _data.email = v), _isValidEmail(_data.email)),
        const SizedBox(height: 15),
        _buildValidatedField("Phone Number", _data.phone, (v) => setState(() => _data.phone = v), _isValidPhone(_data.phone)),
        const SizedBox(height: 15),
        TextFormField(
          decoration: const InputDecoration(labelText: "Current Address", prefixIcon: Icon(Icons.location_on), border: OutlineInputBorder()),
          onChanged: (v) => setState(() => _data.currentAddress = v),
          validator: (v) => (v == null || v.isEmpty) ? "Please enter a valid address." : null, //
        ),
        const SizedBox(height: 15),
        // Sửa lỗi Overflow bằng Expanded cho từng Dropdown
        Row(
          children: [
            Expanded(child: _buildDropdown("City", _cities, _data.city, (v) => setState(() => _data.city = v))),
            const SizedBox(width: 5),
            Expanded(child: _buildDropdown("District", _districts, _data.district, (v) => setState(() => _data.district = v))),
            const SizedBox(width: 5),
            Expanded(child: _buildDropdown("Ward", _wards, _data.ward, (v) => setState(() => _data.ward = v))),
          ],
        ),
      ],
    );
  }

  Widget _buildValidatedField(String label, String initialValue, Function(String) onChanged, bool isValid) {
    return TextFormField(
      initialValue: initialValue,
      onChanged: onChanged,
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
        suffixIcon: Icon(Icons.check_circle, color: isValid ? Colors.green : Colors.grey[300]), //
      ),
      validator: (v) => v!.isEmpty ? "Cần nhập thông tin" : null,
    );
  }

  Widget _buildDropdown(String hint, List<String> items, String? value, Function(String?) onChanged) {
    // KHÔNG bọc Expanded ở đây để tránh lỗi ParentData
    return DropdownButtonFormField<String>(
      isExpanded: true, // Ép nội dung nằm gọn trong ô
      value: value,
      hint: Text(hint, style: const TextStyle(fontSize: 10)),
      items: items.map((e) => DropdownMenuItem(
          value: e,
          child: Text(e, style: const TextStyle(fontSize: 11), overflow: TextOverflow.ellipsis)
      )).toList(),
      onChanged: onChanged,
      decoration: const InputDecoration(contentPadding: EdgeInsets.symmetric(horizontal: 5), border: OutlineInputBorder()),
    );
  }

  Widget _buildCustomControls(ControlsDetails details) {
    return Padding(
      padding: const EdgeInsets.only(top: 20),
      child: Row(
        children: [
          Expanded(
            child: ElevatedButton(
              onPressed: details.onStepContinue,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange, //
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              ),
              child: Text(_currentStep == 0 ? "Continue to Preferences" : "Confirm"),
            ),
          ),
          const SizedBox(width: 12),
          OutlinedButton(
            onPressed: () {},
            style: OutlinedButton.styleFrom(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20))),
            child: const Text("Save Draft", style: TextStyle(color: Colors.black)),
          ),
        ],
      ),
    );
  }
}