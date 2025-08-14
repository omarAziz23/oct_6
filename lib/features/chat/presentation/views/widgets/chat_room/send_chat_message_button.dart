import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/features/chat/data/models/add_student_message/add_student_message_request.dart';
import 'package:october_6/features/chat/presentation/manager/chat_cubit/chat_cubit.dart';

class SendChatMessageButton extends StatelessWidget {
  const SendChatMessageButton({
    super.key,
    required this.channelId,
  });

  final String channelId;

  @override
  Widget build(BuildContext context) {
    final ChatCubit cubit = context.read<ChatCubit>();
    return BlocConsumer<ChatCubit, ChatState>(
      listenWhen: (previous, current) => current is AddStudentMessageSuccess || current is AddStudentMessageFailure,
      listener: (context, state) {
        if (state is AddStudentMessageSuccess) {
          cubit.getChannels();
        }
      },
      builder: (context, state) {
        return GestureDetector(
          onTap: () {
            FocusManager.instance.primaryFocus?.unfocus();
            if (cubit.selectedFile != null || cubit.messageController.text.isNotEmpty) {
              cubit.addStudentMessage(
                messageRequest: AddStudentMessageRequest(
                  message: cubit.messageController.text.isNotEmpty ? cubit.messageController.text.trim() : '',
                  studentCode: cubit.studentCode,
                  channelId: channelId,
                  file: cubit.selectedFile,
                ),
              );
            }
          },
          child: Container(
            padding: EdgeInsets.all(12.r),
            decoration: const BoxDecoration(
              gradient: AppColors.appGradient,
              shape: BoxShape.circle,
            ),
            child: state is AddStudentMessageLoading
                ? SizedBox(
                    width: 24.w,
                    height: 24.w,
                    child: const CircularProgressIndicator(
                      color: AppColors.textWhite,
                      strokeWidth: 1.4,
                    ),
                  )
                : SvgPicture.asset(
                    AppSvgs.send3,
                    width: 24.w,
                    height: 24.h,
                  ),
          ),
        );
      },
    );
  }
}
