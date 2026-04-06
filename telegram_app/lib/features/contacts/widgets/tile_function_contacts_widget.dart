import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:telegram_app/core/general_style/general_color.dart';

class TileFunctionContactsWidget extends StatelessWidget {
  const TileFunctionContactsWidget({
    super.key,
    required this.functionName,
    required this.backgroundColor,
    required this.icon,
  });

  final String functionName;
  final Color backgroundColor;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: () {
        context.push("/contacts");
      },
      enableFeedback: true,
      leading: Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          borderRadius: .circular(10),
          color: backgroundColor,
        ),
        child: Icon(icon, color: GeneralColor.mainWhiteColor, size: 22),
      ),
      title: Text(functionName),
    );
  }
}
