import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:telegram_app/core/general_style/general_color.dart';

class FloatingActionButtonWidget extends StatelessWidget {
  const FloatingActionButtonWidget({
    super.key,
    required this.icon,
    this.mainColor = true, // default value
    required this.pushedPath,
    this.sizeMini = false, // default value
  });
  final IconData icon;
  final bool mainColor;
  final String pushedPath;
  final bool sizeMini;
  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      elevation: 4, // to have shadow behind the widget
      mini: sizeMini,
      backgroundColor: mainColor
          ? GeneralColor.mainBlueColor
          : GeneralColor.mainWhiteColor,
      shape: CircleBorder(),
      foregroundColor: mainColor
          ? GeneralColor.mainWhiteColor
          : GeneralColor.mainDarkGreyColor,
      onPressed: () async {
        await ImagePicker().pickImage(source: ImageSource.gallery);
      },
      child: Icon(icon),
    );
  }
}
