import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/features/chat/presentation/views/widgets/chat_room/chat_message_field.dart';
import 'package:october_6/features/chat/presentation/views/widgets/chat_room/send_chat_message_button.dart';

class ChatMessage extends StatelessWidget {
  const ChatMessage({
    super.key,
    required this.channelId,
  });

  final String channelId;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: 16.w,
      ),
      child: Row(
        children: [
          const ChatMessageField(),
          12.horizontalSpace,
          SendChatMessageButton(
            channelId: channelId,
          ),
        ],
      ),
    );
  }
}
