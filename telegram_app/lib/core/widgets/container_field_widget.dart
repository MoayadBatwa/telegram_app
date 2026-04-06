import 'package:flutter/material.dart';
import 'package:telegram_app/core/general_style/general_color.dart';

class ContainerFieldWidget extends StatelessWidget {
  const ContainerFieldWidget({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: .only(left: 16, right: 16),
      child: Material(
        color: GeneralColor.mainWhiteColor,
        borderRadius: .circular(25),
        child: child,
      ),
    );
  }
}
