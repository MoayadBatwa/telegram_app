import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:telegram_app/core/general_style/general_color.dart';
import 'package:telegram_app/core/routes/route_key.dart';

class TileLogOutWidget extends StatelessWidget {
  const TileLogOutWidget({
    super.key,
    required this.functionName,
    required this.subtitle,
    required this.icon,
  });

  final String functionName;
  final String subtitle;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: () {
        if (functionName == "Account") {
          context.push(RouteKey.account);
        }
      },
      title: Text(functionName),
      subtitle: Text(
        subtitle,
        style: TextStyle(color: GeneralColor.mainLightGreyColor),
      ),
      leading: Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          borderRadius: .circular(10),
        ),
        child: Icon(icon, size: 22),
      ),
    );
  }
}
