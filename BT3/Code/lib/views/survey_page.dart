import 'package:flutter/material.dart';
import '../models/survey_model.dart';
import '../utils/app_styles.dart';
import '../widgets/validation_box.dart';

class SurveyPage extends StatefulWidget {
  const SurveyPage({super.key});

  @override
  State<SurveyPage> createState() => _SurveyPageState();
}

class _SurveyPageState extends State<SurveyPage> {
  final String mssv = "MSSV: 6451071022";

  final List<InterestItem> interests = [
    InterestItem(title: "Phim ảnh (Movies)", icon: Icons.movie),
    InterestItem(title: "Thể thao (Sports)", icon: Icons.sports_basketball),
    InterestItem(title: "Âm nhạc (Music)", icon: Icons.music_note),
    InterestItem(title: "Du lịch (Travel)", icon: Icons.travel_explore),
  ];

  Satisfaction? _satisfaction = Satisfaction.satisfied;
  String errorText = "";

  void _validate() {
    setState(() {
      errorText = interests.any((i) => i.isSelected)
          ? ""
          : "Bạn phải chọn ít nhất 1 sở thích";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Survey", style: TextStyle(color: Colors.white)),
        backgroundColor: AppStyles.primaryColor,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(mssv, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const Divider(),
            const SizedBox(height: 10),

            const Text("SỞ THÍCH (INTERESTS)", style: AppStyles.headerStyle),
            ...interests.map((item) => CheckboxListTile(
              secondary: Icon(item.icon), // Icon bên trái
              title: Text(item.title),
              value: item.isSelected,
              controlAffinity: ListTileControlAffinity.trailing, // Checkbox bên phải
              onChanged: (val) => setState(() => item.isSelected = val!),
            )),

            const SizedBox(height: 15),
            const Text("MỨC ĐỘ HÀI LÒNG (SATISFACTION LEVEL)", style: AppStyles.headerStyle),
            _buildRadio(Satisfaction.satisfied, "Hài lòng (Satisfied)", Icons.sentiment_satisfied),
            _buildRadio(Satisfaction.neutral, "Bình thường (Neutral)", Icons.sentiment_neutral),
            _buildRadio(Satisfaction.unsatisfied, "Chưa hài lòng (Unsatisfied)", Icons.sentiment_dissatisfied),

            ValidationBox(message: errorText),

            const SizedBox(height: 15),
            const Text("GHI CHÚ THÊM (ADDITIONAL NOTES)", style: AppStyles.headerStyle),
            const TextField(
              decoration: InputDecoration(
                hintText: "Ghi chú thêm...",
                border: OutlineInputBorder(),
              ),
              maxLines: 2,
            ),

            const SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
                backgroundColor: AppStyles.primaryColor,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
              ),
              onPressed: _validate,
              child: const Text("Gửi Khảo Sát", style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRadio(Satisfaction value, String title, IconData icon) {
    return RadioListTile<Satisfaction>(
      secondary: Icon(icon), // Icon bên trái
      title: Text(title),
      value: value,
      groupValue: _satisfaction,
      controlAffinity: ListTileControlAffinity.trailing, // Radio bên phải
      onChanged: (val) => setState(() => _satisfaction = val),
    );
  }
}