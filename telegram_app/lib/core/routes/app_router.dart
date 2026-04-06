import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:telegram_app/core/routes/route_key.dart';
import 'package:telegram_app/features/login/screens/bloc/login_bloc.dart';
import 'package:telegram_app/features/login/screens/login_screen.dart';
import 'package:telegram_app/features/contacts/screens/contacts_screen.dart';
import 'package:telegram_app/features/home/bloc/home_bloc.dart';
import 'package:telegram_app/features/home/screens/bottom_nav_bar_scaffold.dart';
import 'package:telegram_app/features/home/screens/home_screen.dart';
import 'package:telegram_app/features/log_out/screens/log_out_screen.dart';
import 'package:telegram_app/features/account/screens/account_screen.dart';
import 'package:telegram_app/features/profile/screens/profile_screen.dart';
import 'package:telegram_app/features/settings/screens/privacy_screen.dart';
import 'package:telegram_app/features/settings/screens/settings_screen.dart';

class AppRouter {
  static final GlobalKey<NavigatorState> _rootNavigatorKey =
      GlobalKey<NavigatorState>();

  final GoRouter router = GoRouter(
    initialLocation: RouteKey.login,
    debugLogDiagnostics: true,
    navigatorKey: _rootNavigatorKey,

    routes: [
      // 1. Login Screen
      GoRoute(
        path: RouteKey.login,
        builder: (context, state) => BlocProvider(
          create: (context) => LoginBloc(),
          child: LoginScreen(),
        ),
      ),

      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            BottomNavBarScaffold(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(
            routes: [
              // 2. Home Screen (Chat List)
              GoRoute(
                path: RouteKey.chat,
                builder: (context, state) => BlocProvider(
                  create: (context) => HomeBloc()..add(LoadData()),
                  child: HomeScreen(),
                ),
              ),
            ],
          ),

          StatefulShellBranch(
            routes: [
              // 3. Contacts List Screen
              GoRoute(
                path: '/contacts',
                builder: (context, state) => ContactsScreen(),
              ),
            ],
          ),

          StatefulShellBranch(
            routes: [
              // 4. Settings Screen
              GoRoute(
                path: RouteKey.settings,
                builder: (context, state) => SettingsScreen(),
              ),
            ],
          ),

          StatefulShellBranch(
            routes: [
              // 5. Personal Profile Screen
              GoRoute(
                path: RouteKey.profile,
                builder: (context, state) => ProfileScreen(),
              ),
            ],
          ),
        ],
      ),

      // 6. Account Screen
      GoRoute(
        path: RouteKey.account,
        builder: (context, state) => AccountScreen(),
      ),

      // 7. Log Out Screen
      GoRoute(
        path: RouteKey.logOut,
        builder: (context, state) => LogOutScreen(),
      ),

      // 8. Privacy Screen
      GoRoute(
        path: RouteKey.privacy,
        builder: (context, state) => PrivacyScreen(),
      ),
    ],
  );
}
