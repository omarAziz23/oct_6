import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/core/models/arguments_models/chat_room_args.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/features/chat/presentation/views/widgets/chat_room/chat_room_body.dart';

class ChatRoom extends StatelessWidget {
  const ChatRoom({super.key, required this.chatRoomArgs});

  final ChatRoomArgs chatRoomArgs;

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: chatRoomArgs.cubit
        ..reset()
        ..getMessages(channelId: chatRoomArgs.channel.channelId.toString()),
      child: Scaffold(
        backgroundColor: DynamicColors.backgroundCard(context),
        body: SafeArea(
          child: ChatRoomBody(
            channel: chatRoomArgs.channel,
          ),
        ),
      ),
    );
  }
}
