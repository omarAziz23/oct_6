import 'package:flutter/material.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/features/chat/presentation/views/widgets/chat_history/chat_history_bloc_builder.dart';
import 'package:october_6/features/chat/presentation/views/widgets/chat_history/chat_history_header.dart';

class ChatHistoryBody extends StatelessWidget {
  const ChatHistoryBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Divider(
          color: DynamicColors.divider(context),
        ),
        const ChatHistoryHeader(),
        const ChatHistoryBlocBuilder(),
      ],
    );
  }
}

