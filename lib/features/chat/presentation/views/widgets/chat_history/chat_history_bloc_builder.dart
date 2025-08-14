import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/features/chat/presentation/manager/chat_cubit/chat_cubit.dart';
import 'package:october_6/features/chat/presentation/views/widgets/chat_history/chat_history_list_view.dart';

class ChatHistoryBlocBuilder extends StatelessWidget {
  const ChatHistoryBlocBuilder({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ChatCubit, ChatState>(
      buildWhen: (previous, current) => current is ChannelsLoading || current is ChannelsSuccess || current is ChannelsFailure,
      builder: (context, state) {
        switch (state) {
          case ChannelsLoading():
            return buildLoading(context);
          case ChannelsSuccess():
            return ChatHistoryListView(channels: state.channels);
          case ChannelsFailure():
            return buildFailure(context, state.errorMessage);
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
