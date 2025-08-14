import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/features/chat/data/models/messages/message_response.dart';
import 'package:october_6/features/chat/presentation/manager/chat_cubit/chat_cubit.dart';
import 'package:october_6/features/chat/presentation/views/widgets/chat_room/chat_message_bubble.dart';

class ChatMessagesList extends StatefulWidget {
  const ChatMessagesList({
    super.key,
    this.isLoading = false,
    required this.channelId,
  });

  final bool isLoading;
  final String channelId;

  @override
  State<ChatMessagesList> createState() => _ChatMessagesListState();
}

class _ChatMessagesListState extends State<ChatMessagesList> {
  late final ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController()..addListener(_onScroll);
    _scrollToBottom();
  }

  void _onScroll() {
    final cubit = context.read<ChatCubit>();

    if (_scrollController.offset <= 200) {
      cubit.tryPaginate(
        scroll: _scrollController.position.pixels,
        maxScroll: _scrollController.position.maxScrollExtent,
        channelId: widget.channelId,
      );
    }
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback(
      (_) {
        if (_scrollController.hasClients) {
          _scrollController.jumpTo(_scrollController.position.maxScrollExtent);
        }
      },
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ChatCubit cubit = context.read<ChatCubit>();
    final List<ChatMessagesModel> messages = cubit.chatMessages;

    return Expanded(
      child: BlocListener<ChatCubit, ChatState>(
        listenWhen: (previous, current) => current is AddStudentMessageSuccess || current is ChatMessagesSuccess,
        listener: (context, state) {
          if (state is AddStudentMessageSuccess) {
            _scrollToBottom();
          }
        },
        child: ListView.separated(
          controller: _scrollController,
          itemBuilder: (context, index) {
            if (index == messages.length) {
              return const Center(
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 16),
                  child: CircularProgressIndicator(
                    color: AppColors.greenBrand,
                  ),
                ),
              );
            }

            final ChatMessagesModel message = messages[index];
            return ChatMessageBubble(
              message: message,
              isMine: message.fromType == 'student',
            );
          },
          separatorBuilder: (context, index) => 16.verticalSpace,
          itemCount: messages.length + (widget.isLoading ? 1 : 0),
          padding: EdgeInsets.symmetric(
            horizontal: 16.w,
            vertical: 16.h,
          ),
        ),
      ),
    );
  }
}
