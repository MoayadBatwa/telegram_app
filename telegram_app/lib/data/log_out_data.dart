import 'package:flutter/material.dart';

abstract class LogOutData {
  static final List<Map<String, dynamic>> logOutItems = [
    {
      'title': 'Add another account',
      'subtitle':
          'Connect other Telegram accounts and easily switch between them.',
      'icon': Icons.person_add_alt_1_outlined,
    },
    {
      'title': 'Set a Passcode',
      'subtitle': 'Lock the app with a passcode so that others can\'t open it.',
      'icon': Icons.key_outlined,
    },
    {
      'title': 'Clear Cache',
      'subtitle':
          'Free up disk space on your device; your media will stay in the cloud.',
      'icon': Icons.delete_outline_rounded,
    },
    {
      'title': 'Change Phone Number',
      'subtitle': 'Move your account, chats and media to a new number.',
      'icon': Icons.phonelink_setup_rounded,
    },
    {
      'title': 'Contact Support',
      'subtitle':
          'Tell us about any issues; logging out doesn\'t usually help.',
      'icon': Icons.help_outline_rounded,
    },
  ];
}
