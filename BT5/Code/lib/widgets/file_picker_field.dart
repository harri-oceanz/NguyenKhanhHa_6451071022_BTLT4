import 'package:flutter/material.dart';

class FilePickerField extends StatelessWidget {
  final String? fileName;
  final VoidCallback onTap;
  final String? errorText;

  const FilePickerField({super.key, this.fileName, required this.onTap, this.errorText});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            border: Border.all(color: errorText != null ? Colors.red : Colors.grey),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            children: [
              ElevatedButton(
                onPressed: onTap,
                style: ElevatedButton.styleFrom(backgroundColor: Colors.grey[300]),
                child: const Text("Chọn Tệp CV", style: TextStyle(color: Colors.black)),
              ),
              const SizedBox(width: 10),
              if (fileName != null)
                Expanded(
                  child: Row(
                    children: [
                      const Icon(Icons.picture_as_pdf, color: Colors.red),
                      const SizedBox(width: 5),
                      Flexible(child: Text(fileName!, overflow: TextOverflow.ellipsis)),
                    ],
                  ),
                ),
            ],
          ),
        ),
        if (errorText != null)
          Padding(
            padding: const EdgeInsets.only(top: 5, left: 12),
            child: Text(errorText!, style: const TextStyle(color: Colors.red, fontSize: 12)),
          ),
      ],
    );
  }
}