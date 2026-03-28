import 'package:flutter/material.dart';
import '../utils/validators.dart';

class InfoScreen extends StatefulWidget {
  @override
  _InfoScreenState createState() => _InfoScreenState();
}

class _InfoScreenState extends State<InfoScreen> {
  final _formKey = GlobalKey<FormState>();
  
  // State quản lý dữ liệu
  String _gender = 'Nam';
  String _maritalStatus = 'Kết hôn';
  double _income = 15.0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('FORM THÔNG TIN CÁ NHÂN', style: TextStyle(color: Colors.white),),
        centerTitle: true,
        backgroundColor: const Color(0xFF134E52),
        leading: const Icon(Icons.arrow_back),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Center(
                child: Text("MSSV: 6451071022",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.blueGrey)),
              ),
              const SizedBox(height: 20),

              const Text('Họ và tên', style: TextStyle(fontWeight: FontWeight.bold)),
              TextFormField(
                decoration: const InputDecoration(hintText: 'Nhập tên của bạn'),
                validator: Validators.validateName,
              ),
              const SizedBox(height: 20),

              const Text('Tuổi', style: TextStyle(fontWeight: FontWeight.bold)),
              TextFormField(
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(hintText: 'Nhập tuổi của bạn'),
                validator: Validators.validateAge,
              ),
              const SizedBox(height: 20),

              const Text('Giới tính', style: TextStyle(fontWeight: FontWeight.bold)),
              DropdownButtonFormField<String>(
                value: _gender,
                items: ['Nam', 'Nữ', 'Khác'].map((val) => 
                  DropdownMenuItem(value: val, child: Text(val))).toList(),
                onChanged: (val) => setState(() => _gender = val!),
              ),
              const SizedBox(height: 20),

              const Text('Tình trạng hôn nhân', style: TextStyle(fontWeight: FontWeight.bold)),
              RadioListTile(
                title: const Text('Độc thân'),
                value: 'Độc thân',
                groupValue: _maritalStatus,
                onChanged: (val) => setState(() => _maritalStatus = val.toString()),
              ),
              RadioListTile(
                title: const Text('Kết hôn'),
                value: 'Kết hôn',
                groupValue: _maritalStatus,
                onChanged: (val) => setState(() => _maritalStatus = val.toString()),
              ),
              RadioListTile(
                title: const Text('Ly hôn'),
                value: 'Ly hôn',
                groupValue: _maritalStatus,
                onChanged: (val) => setState(() => _maritalStatus = val.toString()),
              ),
              const SizedBox(height: 20),

              const Text('Mức thu nhập', style: TextStyle(fontWeight: FontWeight.bold)),
              Align(
                alignment: Alignment.centerRight,
                child: Text('Mức: ${_income.toInt()} tr VND', style: const TextStyle(color: Colors.blue)),
              ),
              Slider(
                value: _income,
                min: 0,
                max: 100,
                divisions: 10,
                activeColor: const Color(0xFF134E52),
                onChanged: (val) => setState(() => _income = val),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text('0\ntr VND'), Text('10\ntr VND'), Text('20\ntr VND'), Text('tr VND'),
                ],
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF134E52),
        onPressed: () {
          if (_formKey.currentState!.validate()) {
            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Đã lưu!')));
          }
        },
        child: const Icon(Icons.save, color: Colors.white),
      ),
    );
  }
}