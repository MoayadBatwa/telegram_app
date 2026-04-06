import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:telegram_app/core/general_style/general_color.dart';
import 'package:telegram_app/core/widgets/container_field_widget.dart';
import 'package:telegram_app/features/account/widgets/tile_account_widget.dart';
import 'package:telegram_app/features/log_out/widgets/tile_log_out_widget.dart';

class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: GeneralColor.backGroundScreenColor,
      appBar: AppBar(
        shadowColor: GeneralColor.appBarShadow,
        foregroundColor: GeneralColor.mainDarkGreyColor,
        backgroundColor: GeneralColor.backGroundScreenColor,
        surfaceTintColor: GeneralColor.mainWhiteColor,
        title: Text(
          'Log Out',
          style: TextStyle(
            color: GeneralColor.mainDarkGreyColor,
            fontWeight: .bold,
            fontSize: 20,
          ),
        ),
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            ContainerFieldWidget(
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  Gap(8),

                  Text(
                    "     Alternative options",
                    style: TextStyle(
                      fontWeight: .bold,
                      color: GeneralColor.mainBlueColor,
                    ),
                  ),

                  TileLogOutWidget(
                    functionName: "966 66 6666666",
                    subtitle: "Tap to change phone number",
                    icon: Icons.call_outlined,
                  ),

                  TileAccountWidget(
                    functionName: "Add Username",
                    icon: Icons.data_usage_outlined,
                  ),

                  TileAccountWidget(
                    functionName: "Add Birthday",
                    icon: Icons.cake_outlined,
                  ),
                ],
              ),
            ),

            Container(
              padding: .all(20),
              alignment: .centerLeft,
              child: RichText(
                text: TextSpan(
                  style: TextStyle(
                    color: GeneralColor.mainLightGreyColor,
                    fontSize: 15,
                  ),
                  children: [
                    TextSpan(
                      text: "Only your contacts can see your birthday. ",
                    ),
                    TextSpan(
                      text: " Change >",
                      style: TextStyle(color: GeneralColor.mainBlueColor),
                    ),
                  ],
                ),
              ),
            ),

            Gap(16),

            ContainerFieldWidget(
              child: Padding(
                padding: const EdgeInsets.only(
                  right: 16,
                  bottom: 16,
                  left: 16,
                  top: 8,
                ),
                child: Column(
                  crossAxisAlignment: .start,
                  children: [
                    Gap(8),

                    Text(
                      "Your name",
                      style: TextStyle(
                        fontWeight: .bold,
                        color: GeneralColor.mainBlueColor,
                      ),
                    ),

                    TextField(
                      decoration: InputDecoration(hintText: 'First name'),
                    ),

                    TextField(
                      decoration: InputDecoration(hintText: 'Last name'),
                    ),
                  ],
                ),
              ),
            ),

            Gap(16),

            ContainerFieldWidget(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: .start,
                  children: [
                    Gap(8),

                    Text(
                      "Your bio",
                      style: TextStyle(
                        fontWeight: .bold,
                        color: GeneralColor.mainBlueColor,
                      ),
                    ),

                    TextField(
                      decoration: InputDecoration(
                        hintText: 'Write about yourself',
                      ),
                    ),
                  ],
                ),
              ),
            ),

            Padding(
              padding: .all(16),
              child: RichText(
                text: TextSpan(
                  style: TextStyle(
                    color: GeneralColor.mainLightGreyColor,
                    fontSize: 15,
                  ),
                  children: [
                    TextSpan(
                      text:
                          "You can add a few lines about yourself. Choose who can see your bio in ",
                    ),
                    TextSpan(
                      text: " Settings.",
                      style: TextStyle(color: GeneralColor.mainBlueColor),
                    ),
                  ],
                ),
              ),
            ),

            ContainerFieldWidget(
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  TileAccountWidget(
                    functionName: "Add Personal channel",
                    icon: Icons.wifi_calling_3_outlined,
                  ),
                ],
              ),
            ),

            Gap(16),

            ContainerFieldWidget(
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  TileAccountWidget(
                    functionName: "Add Account",
                    icon: Icons.person_add_alt_1_outlined,
                  ),

                  ListTile(
                    onTap: () {},
                    title: Text(
                      "Log Out",
                      style: TextStyle(color: GeneralColor.mainRedColor),
                    ),

                    leading: Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(borderRadius: .circular(10)),
                      child: Icon(
                        Icons.logout,
                        size: 22,
                        color: GeneralColor.mainRedColor,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
