import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/helpers/extensions.dart';
import 'package:october_6/core/models/arguments_models/chat_room_args.dart';
import 'package:october_6/core/routing/routes.dart';
import 'package:october_6/features/chat/data/models/channel_model.dart';
import 'package:october_6/features/chat/presentation/manager/chat_cubit/chat_cubit.dart';
import 'package:october_6/features/chat/presentation/views/widgets/chat_history/chat_history_list_view_item.dart';

class ChatHistoryListView extends StatelessWidget {
  const ChatHistoryListView({
    super.key,
    required this.channels,
  });

  final List<ChannelModel> channels;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListView.separated(
        itemBuilder: (context, index) {
          return InkWell(
            onTap: () {
              context.pushNamed(
                Routes.chatRoom,
                arguments: ChatRoomArgs(
                  channel: channels[index],
                  cubit: context.read<ChatCubit>(),
                ),
              );
            },
            borderRadius: BorderRadius.circular(4.r),
            child: ChatHistoryListViewItem(
              channel: channels[index],
            ),
          );
        },
        separatorBuilder: (_, __) => 16.verticalSpace,
        itemCount: channels.length,
        padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 16.w),
      ),
    );
  }
}
