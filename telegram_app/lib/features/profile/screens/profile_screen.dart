import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:image_picker/image_picker.dart';
import 'package:telegram_app/core/general_style/general_color.dart';
import 'package:telegram_app/core/widgets/container_field_widget.dart';
import 'package:telegram_app/data/profile_data.dart';
import 'package:telegram_app/features/profile/widgets/profile_item_widget.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> profileItems = ProfileData.profileItems;

    return Scaffold(
      backgroundColor: GeneralColor.backGroundScreenColor,
      body: SafeArea(
        child: Column(
          children: [
            Gap(24),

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

            Text("MoayadFB", style: TextStyle(fontSize: 24, fontWeight: .bold)),

            Text(
              "online",
              style: TextStyle(
                fontSize: 13,
                color: GeneralColor.mainLightGreyColor,
              ),
            ),

            Gap(16),

            Row(
              children: [
                Gap(16),
                Expanded(
                  child: ProfileItemWidget(
                    name: profileItems[0]["name"],
                    icon: profileItems[0]["icon"],
                    path: profileItems[0]["path"],
                  ),
                ),
                Gap(6),
                Expanded(
                  child: ProfileItemWidget(
                    name: profileItems[1]["name"],
                    icon: profileItems[1]["icon"],
                    path: profileItems[1]["path"],
                  ),
                ),
                Gap(6),
                Expanded(
                  child: ProfileItemWidget(
                    name: profileItems[2]["name"],
                    icon: profileItems[2]["icon"],
                    path: profileItems[2]["path"],
                  ),
                ),
                Gap(16),
              ],
            ),

            Gap(16),

            ContainerFieldWidget(
              child: ListView.builder(
                shrinkWrap: true,
                itemCount: 1,
                itemBuilder: (context, index) {
                  return ListTile(
                    title: Text(
                      "Bio",
                      style: TextStyle(color: GeneralColor.mainDarkGreyColor),
                    ),
                    subtitle: Text(
                      "Hi, My name is Moayad",
                      style: TextStyle(color: GeneralColor.mainLightGreyColor),
                    ),
                  );
                },
              ),
            ),

            Gap(16),
          ],
        ),
      ),
    );
  }
}
