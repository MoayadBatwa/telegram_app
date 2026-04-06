import 'package:flutter/material.dart';

abstract class SettingsData {
  static final List<Map<String, dynamic>> settingsItems = [
  {
    'title': 'Account',
    'subtitle': 'Number, Username, Bio',
    'icon': Icons.person_rounded,
    'color': const Color.fromARGB(255, 33, 149, 243),
  },
  {
    'title': 'Chat Settings',
    'subtitle': 'Wallpaper, Night Mode, Animations',
    'icon': Icons.chat_bubble_rounded,
    'color': const Color.fromARGB(255, 255, 162, 0),
  },
  {
    'title': 'Privacy & Security',
    'subtitle': 'Last Seen, Devices, Passkeys',
    'icon': Icons.lock_rounded,
    'color': const Color.fromARGB(253, 76, 175, 79),
  },
  {
    'title': 'Notifications',
    'subtitle': 'Sounds, Calls, Badges',
    'icon': Icons.notifications_none,
    'color': const Color.fromARGB(255, 244, 67, 54),
  },
  {
    'title': 'Data and Storage',
    'subtitle': 'Media download settings',
    'icon': Icons.pie_chart_rounded,
    'color': const Color.fromARGB(255, 33, 149, 243),
  },
  {
    'title': 'Chat Folders',
    'subtitle': 'Sort chats into folders',
    'icon': Icons.folder_open,
    'color': const Color.fromARGB(255, 3, 168, 244),
  },
  {
    'title': 'Devices',
    'subtitle': 'Manage connected devices',
    'icon': Icons.devices,
    'color': const Color.fromARGB(255, 0, 187, 212),
  },
  {
    'title': 'Power Saving',
    'subtitle': 'Reduce power usage on low charge',
    'icon': Icons.battery_charging_full,
    'color': const Color.fromARGB(255, 255, 111, 0),
  },
  {
    'title': 'Language',
    'subtitle': 'English',
    'icon': Icons.language,
    'color': const Color.fromARGB(255, 155, 39, 176),
  },
  {
    'title': 'Telegram Premium',
    'icon': Icons.stars,
    'color': const Color.fromARGB(255, 106, 134, 246),
  },
  {
    'title': 'Telegram Stars',
    'icon': Icons.grade,
    'color': const Color.fromARGB(255, 255, 162, 0),
  },
  {
    'title': 'Telegram Business',
    'icon': Icons.storefront,
    'color': const Color.fromARGB(255, 238, 77, 96),
  },
  {
    'title': 'Send a Gift',
    'icon': Icons.card_giftcard,
    'color': const Color.fromARGB(255, 240, 135, 49),
  },
  {
    'title': 'Ask a Question',
    'icon': Icons.question_answer_rounded,
    'color': const Color.fromARGB(255, 245, 165, 35),
  },
  {
    'title': 'Telegram FAQ',
    'icon': Icons.help_rounded,
    'color': const Color.fromARGB(255, 41, 160, 224),
  },
  {
    'title': 'Telegram Features',
    'icon': Icons.lightbulb_rounded,
    'color': const Color.fromARGB(255, 175, 107, 247),
  },
  {
    'title': 'Privacy Policy',
    'icon': Icons.verified_user_rounded,
    'color': const Color.fromARGB(255, 76, 191, 78),
  },
];

static final List<Map<String, dynamic>> privacyData = [
  {
    'title': 'Personal Information',
    'subtitle': 'Name, email address, phone number, and account credentials.',
  },
  {
    'title': 'Precise Location',
    'subtitle': 'GPS coordinates used for navigation or local services.',
  },
  {
    'title': 'Financial Details',
    'subtitle': 'Payment methods, transaction history, and billing info.',
  },
  {
    'title': 'Health & Fitness',
    'subtitle': 'Medical records, exercise logs, and biometric data.',
  },
  {
    'title': 'Device & Technical Data',
    'subtitle': 'IP address, operating system, and unique device IDs.',
  },
  {
    'title': 'App Activity',
    'subtitle': 'Page views, clickstreams, and interaction patterns.',
  },
  {
    'title': 'Sensitive Info',
    'subtitle': 'Racial origin, religious beliefs, or sexual orientation.',
  },
  {
    'title': 'Third-Party Sharing',
    'subtitle': 'Data sent to analytics, advertising, or cloud partners.',
  },
  {
    'title': 'User Rights',
    'subtitle': 'Options to access, correct, or delete your personal data.',
  },
  {
    'title': 'Data Retention',
    'subtitle': 'Information on how long your data is stored and secured.',
  },
];

}