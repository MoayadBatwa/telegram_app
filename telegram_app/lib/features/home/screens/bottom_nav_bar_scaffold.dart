import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:telegram_app/core/general_style/general_color.dart';
import 'package:telegram_app/features/home/screens/floating_action_button_list_widget.dart';

class BottomNavBarScaffold extends StatelessWidget {
  const BottomNavBarScaffold({super.key, required this.navigationShell});
  final StatefulNavigationShell navigationShell;
  @override
  Widget build(BuildContext context) {
    // List of floating action button items 
    final List<Widget> floatingActionButtonsScreen = FloatingActionButtonListWidget.floatingActionButtons;


    return Scaffold(
      extendBody: true, // to show body Screen behind bottomNavBar

      floatingActionButtonLocation: navigationShell.currentIndex != 3
          ? .endFloat
          : .miniCenterFloat,

      body: navigationShell,

      bottomNavigationBar: Container(
        margin: .only(bottom: 20, left: 15, right: 15),
        clipBehavior: .antiAlias,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(100)),
        ),
        child: NavigationBar(
          indicatorColor: Color.fromARGB(255, 228, 243, 255),
          backgroundColor: Colors.white,
          height: 70,
          selectedIndex: navigationShell.currentIndex, // smart current index
          animationDuration: Duration(seconds: 2),
          onDestinationSelected: (value) =>
              navigationShell.goBranch(value), // shall.indexed goBranch
          destinations: [
            NavigationDestination(
              label: 'Chats',
              icon: Icon(Icons.chat_bubble_outline),
              selectedIcon: Icon(
                Icons.chat_bubble,
                color: GeneralColor.mainBlueColor,
              ),
            ),

            NavigationDestination(
              label: 'Contacts',
              icon: Icon(Icons.contacts_outlined),
              selectedIcon: Icon(
                Icons.contacts,
                color: GeneralColor.mainBlueColor,
              ),
            ),
            NavigationDestination(
              label: 'Settings',
              icon: Icon(Icons.settings_outlined),
              selectedIcon: Icon(
                Icons.settings,
                color: GeneralColor.mainBlueColor,
              ),
            ),
            NavigationDestination(
              label: 'Profile',
              icon: Icon(Icons.person_outline),
              selectedIcon: Icon(
                Icons.person,
                color: GeneralColor.mainBlueColor,
              ),
            ),
          ],
        ),
      ),

      floatingActionButton: floatingActionButtonsScreen[navigationShell.currentIndex],
    );
  }
}
