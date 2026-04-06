import 'package:flutter/material.dart';
import 'package:telegram_app/core/general_style/general_color.dart';

class TileAccountWidget extends StatelessWidget {
  const TileAccountWidget({
    super.key,
    required this.functionName,
    required this.icon,
  });

  final String functionName;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: () {},
      title: Text(
        functionName,
        style: TextStyle(color: GeneralColor.mainBlueColor),
      ),

      leading: Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(borderRadius: .circular(10)),
        child: Icon(icon, size: 22, color: GeneralColor.mainBlueColor),
      ),
    );
  }
}
