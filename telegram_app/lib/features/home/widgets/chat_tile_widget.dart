import 'package:flutter/material.dart';
import 'package:telegram_app/core/general_style/general_color.dart';
import 'package:telegram_app/core/models/chat/chat_model.dart';

class ChatTileWidget extends StatelessWidget {
  const ChatTileWidget({super.key, required this.chat});
  final ChatModel chat;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: () async {
        await Future.delayed(Duration(milliseconds: 150));
      },
      leading: CircleAvatar(
        radius: 28,
        backgroundImage: NetworkImage(chat.avatarUrl),
      ),
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SizedBox(
            width: 200,
            child: Text(
              chat.name,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Text(
            chat.time,
            style: TextStyle(
              fontSize: 11,
              color: GeneralColor.mainLightGreyColor,
              fontWeight: .bold,
            ),
          ),
        ],
      ),
      subtitle: Padding(
        padding: const EdgeInsets.only(top: 5),
        child: SizedBox(
          width: 200,
          child: Text(
            chat.lastMessage,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 14),
          ),
        ),
      ),
    );
  }
}
