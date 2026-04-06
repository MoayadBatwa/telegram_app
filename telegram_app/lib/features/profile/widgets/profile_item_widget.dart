import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:telegram_app/core/general_style/general_color.dart';
import 'package:telegram_app/core/routes/route_key.dart';

class ProfileItemWidget extends StatelessWidget {
  const ProfileItemWidget({
    super.key,
    required this.name,
    required this.icon,
    required this.path,
  });

  final String name;
  final IconData icon;
  final String path;

  @override
  Widget build(BuildContext context) {
    return FilledButton(
      style: FilledButton.styleFrom(
        backgroundColor: GeneralColor.mainWhiteColor,
        foregroundColor: GeneralColor.mainDarkGreyColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        padding: .all(8),
      ),
      onPressed: () async {
        if (path == RouteKey.account){
        context.push(path);}
        else if (path == RouteKey.settings){
          context.go(path);
        }
        else { 
        await ImagePicker().pickImage(source: ImageSource.gallery);
      }
      },
      child: Column(
        mainAxisAlignment: .center,
        children: [
          Icon(icon, size: 26),
          Text(name, style: TextStyle(fontSize: 11)),
        ],
      ),
    );
  }
}
