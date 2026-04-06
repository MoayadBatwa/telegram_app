import 'package:flutter/material.dart';
import 'package:telegram_app/core/routes/route_key.dart';

abstract class ProfileData {
  static final List<Map<String, dynamic>> profileItems = [
    {'name': 'Set photo', 'icon': Icons.add_a_photo_outlined, 'path':RouteKey.chat},
    {'name': 'Edit Info', 'icon': Icons.edit_outlined, 'path':RouteKey.account},
    {'name': 'Settings', 'icon': Icons.settings_outlined, 'path':RouteKey.settings},
  ];
}
