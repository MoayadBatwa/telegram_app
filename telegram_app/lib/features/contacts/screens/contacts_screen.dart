import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:telegram_app/core/general_style/general_color.dart';
import 'package:telegram_app/core/widgets/container_field_widget.dart';
import 'package:telegram_app/features/contacts/widgets/tile_function_contacts_widget.dart';

class ContactsScreen extends StatelessWidget {
  const ContactsScreen({super.key});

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
          'Contacts',
          style: TextStyle(
            color: GeneralColor.mainDarkGreyColor,
            fontWeight: .bold,
            fontSize: 20,
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.sort, color: GeneralColor.mainDarkGreyColor),
            onPressed: () {},
          ),
        ],
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            ContainerFieldWidget(
              child: TextField(
                onTapOutside: (t) {
                  FocusManager.instance.primaryFocus?.unfocus();
                },
                decoration: InputDecoration(
                  hint: Text('Search Contacts', style: TextStyle(fontSize: 15)),
                  border: .none,
                  prefixIcon: Icon(Icons.search, size: 20),
                ),
              ),
            ),

            Gap(16),

            ContainerFieldWidget(
              child: Column(
                children: [
                  TileFunctionContactsWidget(
                    functionName: "Invite Friends",
                    backgroundColor: GeneralColor.mainBlueColor,
                    icon: Icons.person_add,
                  ),

                  TileFunctionContactsWidget(
                    functionName: "Recent Calls",
                    backgroundColor: Colors.green,
                    icon: Icons.call,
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
                    "     Sorted by name",
                    style: TextStyle(
                      fontWeight: .bold,
                      color: GeneralColor.mainBlueColor,
                    ),
                  ),

                  ListView.builder(
                    primary: false,
                    shrinkWrap: true,
                    itemCount: 10,
                    itemBuilder: (context, index) {
                      return ListTile(
                        onTap: () {},

                        leading: CircleAvatar(
                          backgroundImage: NetworkImage(
                            "https://i.pravatar.cc/150?u=telegram",
                          ),
                        ),
                        title: Text("Contact Name"),
                        subtitle: Text(
                          "is online?",
                          style: TextStyle(
                            color: GeneralColor.mainLightGreyColor,
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),

            Gap(120),
          ],
        ),
      ),
    );
  }
}
