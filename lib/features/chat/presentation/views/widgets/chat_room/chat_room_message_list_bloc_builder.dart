import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/features/chat/data/models/messages/message_response.dart';
import 'package:october_6/features/chat/presentation/manager/chat_cubit/chat_cubit.dart';
import 'package:october_6/features/chat/presentation/views/widgets/chat_room/chat_messages_list.dart';

class ChatRoomMessageListBlocBuilder extends StatelessWidget {
  const ChatRoomMessageListBlocBuilder({
    super.key, required this.channelId,
  });
  final String channelId;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ChatCubit, ChatState>(
      buildWhen: (previous, current) =>
          current is ChatMessagesLoading ||
          current is ChatMessagesSuccess ||
          current is ChatMessagesFailure ||
          current is ChatMessagesPaginationLoading,
      builder: (context, state) {
        switch (state) {
          case ChatMessagesLoading():
            return buildLoading(context);
          case ChatMessagesSuccess():
            return buildSuccess(context, false);
          case ChatMessagesFailure():
            return buildFailure(context, state.errorMessage);
          case ChatMessagesPaginationLoading():
            return buildSuccess(context, true);

          default:
            return const SizedBox.shrink();
        }
      },
    );
  }

  Widget buildLoading(BuildContext context) {
    return const Expanded(
      child: Center(
        child: CircularProgressIndicator(
          color: AppColors.greenBrand,
        ),
      ),
    );
  }

  Widget buildSuccess(BuildContext context, bool isLoading) {
    final ChatCubit cubit = context.read<ChatCubit>();
    final List<ChatMessagesModel> message = cubit.chatMessages;
    return message.isNotEmpty
        ? ChatMessagesList(isLoading: isLoading,channelId: channelId,)
        : Expanded(
            child: Center(
              child: Text(
                'لا يوجد رسائل',
                style: TextStyles.styleH1Bold16(context),
                textAlign: TextAlign.center,
              ),
            ),
          );
  }

  Widget buildFailure(BuildContext context, String message) {
    return Expanded(
      child: Center(
        child: Text(
          message,
          style: TextStyles.styleH1Bold16(context),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
