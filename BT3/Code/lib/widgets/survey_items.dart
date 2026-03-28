import 'package:flutter/material.dart';

// Widget cho Checkbox (Sở thích)
class CustomCheckboxTile extends StatelessWidget {
  final String title;
  final IconData icon;
  final bool value;
  final ValueChanged<bool?> onChanged;

  const CustomCheckboxTile({
    required this.title,
    required this.icon,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return CheckboxListTile(
      secondary: Icon(icon, size: 20),
      title: Text(title, style: TextStyle(fontSize: 14)),
      value: value,
      onChanged: onChanged,
      controlAffinity: ListTileControlAffinity.trailing, // Đẩy checkbox sang phải
      contentPadding: EdgeInsets.zero,
    );
  }
}

// Widget cho Radio (Mức độ hài lòng)
class CustomRadioTile<T> extends StatelessWidget {
  final String title;
  final IconData icon;
  final T value;
  final T? groupValue;
  final ValueChanged<T?> onChanged;

  const CustomRadioTile({
    required this.title,
    required this.icon,
    required this.value,
    required this.groupValue,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return RadioListTile<T>(
      secondary: Icon(icon, size: 20),
      title: Text(title, style: TextStyle(fontSize: 14)),
      value: value,
      groupValue: groupValue,
      onChanged: onChanged,
      controlAffinity: ListTileControlAffinity.trailing, // Đẩy radio sang phải
      contentPadding: EdgeInsets.zero,
    );
  }
}