import 'package:flutter/material.dart';

class AvatarPicker extends StatelessWidget {
  final VoidCallback onTap;
  const AvatarPicker({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const CircleAvatar(
          radius: 50,
          backgroundImage: NetworkImage('https://i.pravatar.cc/150?img=32'),
        ),
        TextButton.icon(
          onPressed: onTap,
          icon: const Icon(Icons.image, size: 18),
          label: const Text("Change Avatar"),
          style: TextButton.styleFrom(foregroundColor: Colors.black),
        ),
      ],
    );
  }
}