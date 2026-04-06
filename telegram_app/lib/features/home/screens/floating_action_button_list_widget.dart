import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:image_picker/image_picker.dart';
import 'package:telegram_app/core/general_style/general_color.dart';
import 'package:telegram_app/core/routes/route_key.dart';
import 'package:telegram_app/features/home/widgets/floating_action_button_widget.dart';

class FloatingActionButtonListWidget {
  static List<Widget> floatingActionButtons = [
      Column(
        mainAxisAlignment: .end,
        children: [
          FloatingActionButtonWidget(
            icon: Icons.photo_camera_outlined,
            pushedPath: RouteKey.chat,
            sizeMini: true,
            mainColor: false,
          ),

          Gap(5),

          FloatingActionButtonWidget(
            icon: Icons.add_comment,
            pushedPath: RouteKey.chat,
          ),
        ],
      ),

      FloatingActionButtonWidget(
        icon: Icons.add_comment,
        pushedPath: RouteKey.chat,
      ),

      SizedBox.shrink(),

      InkWell(
        onTap: () async {
        await ImagePicker().pickImage(source: ImageSource.gallery);
      },
        child: Container(
          alignment: .bottomCenter,
          width: 150,
          height: 44,
          decoration: BoxDecoration(
            borderRadius: .circular(25),
            color: GeneralColor.mainBlueColor,
            border: Border.all(width: 3, color: GeneralColor.mainWhiteColor),
          ),
          child: Center(
            child: Row(
              mainAxisAlignment: .center,
              children: [
                Icon(Icons.photo_camera, color: GeneralColor.mainWhiteColor),
                Gap(5),
                Text(
                  "Add a post",
                  style: TextStyle(
                    color: GeneralColor.mainWhiteColor,
                    fontWeight: .bold,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    ];
}