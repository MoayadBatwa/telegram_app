import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:telegram_app/core/general_style/general_color.dart';
import 'package:telegram_app/core/routes/route_key.dart';
import 'package:telegram_app/core/widgets/container_field_widget.dart';
import 'package:telegram_app/data/log_out_data.dart';
import 'package:telegram_app/features/log_out/widgets/tile_log_out_widget.dart';

class LogOutScreen extends StatelessWidget {
  const LogOutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // List of logout items
    final List<Map<String, dynamic>> logOutItems = LogOutData.logOutItems;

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
                  Gap(16),

                  Text(
                    "     Alternative options",
                    style: TextStyle(
                      fontWeight: .bold,
                      color: GeneralColor.mainBlueColor,
                    ),
                  ),

                  ListView.separated(
                    separatorBuilder: (context, index) =>
                        Divider(color: GeneralColor.backGroundScreenColor),
                    primary: false,
                    shrinkWrap: true,
                    itemCount: logOutItems.length,
                    itemBuilder: (context, index) {
                      return TileLogOutWidget(
                        functionName: logOutItems[index]["title"],
                        subtitle: logOutItems[index]["subtitle"],
                        icon: logOutItems[index]["icon"],
                      );
                    },
                  ),
                ],
              ),
            ),

            Gap(16),

            ContainerFieldWidget(
              child: SizedBox(
                width: double.infinity,
                child: FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: GeneralColor.mainWhiteColor,
                    foregroundColor: GeneralColor.mainDarkGreyColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    padding: .all(8),
                  ),
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        return AlertDialog(
                          backgroundColor: GeneralColor.backGroundScreenColor,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15.0),
                          ),
                          title: const Text(
                            'Log Out',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 20,
                            ),
                          ),
                          content: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: const [
                              Text(
                                'Are you sure you want to log out?',
                                style: TextStyle(fontSize: 16),
                              ),
                              SizedBox(height: 16),
                              Text(
                                'This will cancel all your Secret Chats.',
                                style: TextStyle(fontSize: 16),
                              ),
                              SizedBox(height: 16),
                              Text(
                                'You can use Telegram on all your devices at once and use several accounts in the same app.',
                                style: TextStyle(fontSize: 16),
                              ),
                            ],
                          ),
                          actions: [
                            TextButton(
                              onPressed: () => context.pop(),
                              child: Text(
                                'Cancel',
                                style: TextStyle(
                                  color: GeneralColor.mainBlueColor,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 16,
                                ),
                              ),
                            ),
                            TextButton(
                              onPressed: () {
                                context.go(RouteKey.login);
                              },
                              child: Text(
                                'Log Out',
                                style: TextStyle(
                                  color: GeneralColor.mainBlueColor,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 16,
                                ),
                              ),
                            ),
                          ],
                        );
                      },
                    );
                  },
                  child: Align(
                    alignment: .centerLeft,
                    child: Text(
                      "     Log Out",
                      style: TextStyle(
                        fontSize: 15,
                        color: GeneralColor.mainRedColor,
                      ),
                      textAlign: .end,
                    ),
                  ),
                ),
              ),
            ),

            Container(
              padding: .all(20),
              alignment: .centerLeft,
              child: Text(
                "Logging out deactivates all Secret Chats.",
                style: TextStyle(color: GeneralColor.mainLightGreyColor),
              ),
            ),

            Gap(120),
          ],
        ),
      ),
    );
  }
}
