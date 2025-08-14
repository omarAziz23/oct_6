import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/features/chat/data/models/channel_model.dart';
import 'package:october_6/features/chat/presentation/views/widgets/chat_room/chat_message.dart';
import 'package:october_6/features/chat/presentation/views/widgets/chat_room/chat_room_app_bar.dart';
import 'package:october_6/features/chat/presentation/views/widgets/chat_room/chat_room_message_list_bloc_builder.dart';

class ChatRoomBody extends StatelessWidget {
  const ChatRoomBody({super.key, required this.channel});

  final ChannelModel channel;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ChatRoomAppBar(
          channel: channel,
        ),
        Divider(
          color: DynamicColors.divider(context),
        ),
        ChatRoomMessageListBlocBuilder(
          channelId: channel.channelId.toString(),
        ),
        ChatMessage(
          channelId: channel.channelId.toString(),
        ),
        16.verticalSpace,
      ],
    );
  }
}
