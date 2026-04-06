import 'package:flutter/material.dart';

class PupUpItemWidget extends StatelessWidget {
  const PupUpItemWidget({super.key, required this.icon, required this.title});
  final IconData icon;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Row(
        children: [
          Icon(icon, size: 22),
          const SizedBox(width: 12),
          Text(title, style: const TextStyle(fontSize: 15)),
        ],
      );
  }
}