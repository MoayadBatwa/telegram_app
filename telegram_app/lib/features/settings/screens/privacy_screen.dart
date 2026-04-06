import 'package:flutter/material.dart';
import 'package:telegram_app/data/settings_data.dart';

class PrivacyScreen extends StatelessWidget {
  const PrivacyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // List of privacyData items
    final List<Map<String, dynamic>> privacyData = SettingsData.privacyData;

    return Scaffold(
      appBar: AppBar(title: Text("Telegram Privacy Policy")),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              ListView.separated(
                shrinkWrap: true,
                separatorBuilder: (context, index) => Divider(),
                itemCount: privacyData.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    title: Text(privacyData[index]['title']),
                    subtitle: Text(privacyData[index]['subtitle']),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
