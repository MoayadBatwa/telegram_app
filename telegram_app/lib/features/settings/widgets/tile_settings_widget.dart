import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:telegram_app/core/general_style/general_color.dart';
import 'package:telegram_app/core/routes/route_key.dart';

class TileSettingsWidget extends StatelessWidget {
  const TileSettingsWidget({
    super.key,
    required this.functionName,
    this.description,
    required this.backgroundColor,
    required this.icon,
  });

  final String functionName;
  final String? description;
  final Color backgroundColor;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: () {
        if (functionName == "Account") {
          context.push(RouteKey.account);
        }
        if (functionName == "Privacy Policy") {
          context.push(RouteKey.privacy);
        }
      },
      title: Text(functionName),
      subtitle: (description != null)
          ? Text(
              description!,
              style: TextStyle(color: GeneralColor.mainLightGreyColor),
            )
          : null,
      leading: Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          borderRadius: .circular(10),
          color: backgroundColor,
        ),
        child: Icon(icon, color: GeneralColor.mainWhiteColor, size: 22),
      ),
    );
  }
}
