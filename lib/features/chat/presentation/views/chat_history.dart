import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/core/di/service_locator.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/widgets/custom_app_bar.dart';
import 'package:october_6/features/chat/presentation/manager/chat_cubit/chat_cubit.dart';
import 'package:october_6/features/chat/presentation/views/widgets/chat_history/chat_history_body.dart';

class ChatHistory extends StatelessWidget {
  const ChatHistory({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt.get<ChatCubit>()..getChannels(),
      child: Scaffold(
        backgroundColor: DynamicColors.backgroundCard(context),
        appBar: const CustomAppBar(title: 'التحدث الى مراكز 6 اكتوبر'),
        body: const ChatHistoryBody(),
      ),
    );
  }
}
