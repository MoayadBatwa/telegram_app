import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:telegram_app/core/general_style/general_color.dart';
import 'package:telegram_app/core/routes/route_key.dart';
import 'package:telegram_app/core/widgets/container_field_widget.dart';
import 'package:telegram_app/data/settings_data.dart';
import 'package:telegram_app/features/settings/widgets/tile_settings_widget.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // List of settings items
    final List<Map<String, dynamic>> settingsItems = SettingsData.settingsItems;

    return Scaffold(
      backgroundColor: GeneralColor.backGroundScreenColor,
      appBar: AppBar(
        shadowColor: GeneralColor.appBarShadow,
        foregroundColor: GeneralColor.mainDarkGreyColor,
        backgroundColor: GeneralColor.backGroundScreenColor,
        surfaceTintColor: GeneralColor.mainWhiteColor,
        title: Text(
          'Settings',
          style: TextStyle(
            color: GeneralColor.mainDarkGreyColor,
            fontWeight: .bold,
            fontSize: 20,
          ),
        ),
        actions: [
          IconButton(icon: Icon(Icons.search), onPressed: () {}),

          PopupMenuButton(
            color: GeneralColor.mainWhiteColor,
            constraints: BoxConstraints(maxWidth: 300),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            onSelected: (value) {
              if (value == 'logOut') {
                context.push(RouteKey.logOut);
              }
            },
            itemBuilder: (context) => [
              PopupMenuItem(
                value: 'logOut',
                child: Row(
                  children: [
                    Icon(Icons.logout, size: 22),
                    const SizedBox(width: 12),
                    Text('Log Out', style: const TextStyle(fontSize: 15)),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            InkWell(
              onTap: () async {
                await ImagePicker().pickImage(source: ImageSource.gallery);
              },
              child: Stack(
                clipBehavior: .none,
                children: [
                  CircleAvatar(backgroundColor: Colors.orange, radius: 50),
              
                  Positioned(
                    top: 60,
                    right: -5,
                    child: CircleAvatar(
                      backgroundColor: GeneralColor.backGroundScreenColor,
                      radius: 21,
                      child: CircleAvatar(
                        backgroundColor: GeneralColor.mainBlueColor,
                        radius: 18,
                        child: Icon(
                          Icons.photo_camera,
                          color: GeneralColor.mainWhiteColor,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            Gap(8),

            Text("MoayadFB", style: TextStyle(fontSize: 24, fontWeight: .bold),),

            Text("+966 12 3456789", style: TextStyle(fontSize: 13, color: GeneralColor.mainLightGreyColor),),

            Gap(16),

            ContainerFieldWidget(
              child: Column(
                children: [
                  ListView.builder(
                    primary: false,
                    shrinkWrap: true,
                    itemCount: 9,
                    itemBuilder: (context, index) {
                      return TileSettingsWidget(
                        functionName: settingsItems[index]["title"],
                        backgroundColor: settingsItems[index]["color"],
                        icon: settingsItems[index]["icon"],
                        description: settingsItems[index]["subtitle"],
                      );
                    },
                  ),
                ],
              ),
            ),

            Gap(16),

            ContainerFieldWidget(
              child: Column(
                children: [
                  ListView.builder(
                    primary: false,
                    shrinkWrap: true,
                    itemCount: 4,
                    itemBuilder: (context, index) {
                      index = index + 9;
                      return TileSettingsWidget(
                        functionName: settingsItems[index]["title"],
                        backgroundColor: settingsItems[index]["color"],
                        icon: settingsItems[index]["icon"],
                      );
                    },
                  ),
                ],
              ),
            ),

            Gap(16),

            ContainerFieldWidget(
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  Gap(16),

                  Text(
                    "     Help",
                    style: TextStyle(
                      fontWeight: .bold,
                      color: GeneralColor.mainBlueColor,
                    ),
                  ),

                  ListView.builder(
                    primary: false,
                    shrinkWrap: true,
                    itemCount: settingsItems.length - 13,
                    itemBuilder: (context, index) {
                      index = index + 13;
                      return TileSettingsWidget(
                        functionName: settingsItems[index]["title"],
                        backgroundColor: settingsItems[index]["color"],
                        icon: settingsItems[index]["icon"],
                      );
                    },
                  ),
                ],
              ),
            ),

            Gap(16),

            RichText(
              textAlign: .center,
              text: TextSpan(
                style: TextStyle(
                  color: GeneralColor.mainLightGreyColor,
                  fontSize: 15,
                ),
                children: [
                  TextSpan(text: "Telegram for Android "),
                  TextSpan(
                    text: "v1.2.3\n",
                    style: TextStyle(fontWeight: .bold),
                  ),
                  TextSpan(text: "store bundled"),
                ],
              ),
              maxLines: 2,
              overflow: .ellipsis,
            ),

            Gap(120),
          ],
        ),
      ),
    );
  }
}
