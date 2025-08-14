import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:image_picker/image_picker.dart';
import 'package:october_6/core/helpers/toast_helper.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/features/chat/presentation/manager/chat_cubit/chat_cubit.dart';

class ChatMessageField extends StatelessWidget {
  const ChatMessageField({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final ChatCubit cubit = context.read<ChatCubit>();
    return Expanded(
      child: TextFormField(
        controller: context.read<ChatCubit>().messageController,
        style: TextStyles.styleParagraphRegular16(context),
        decoration: InputDecoration(
          isDense: true,
          hintText: 'اكتب رسالتك هنا...',
          hintStyle: TextStyles.styleParagraphRegular16(context),
          suffixIcon: BlocBuilder<ChatCubit, ChatState>(
            builder: (context, state) {
              if (cubit.selectedFile == null) {
                return IconButton(
                  icon: SvgPicture.asset(
                    AppSvgs.galleryAdd,
                    height: 24.h,
                  ),
                  onPressed: state is AddStudentMessageLoading
                      ? null
                      : () async {
                          final ImagePicker picker = ImagePicker();
                          final XFile? pickedImage = await picker.pickImage(source: ImageSource.gallery);

                          if (pickedImage != null) {
                            File file = File(pickedImage.path);
                            cubit.pickFile(file);
                          } else {
                            ToastHelper.showErrorToast('لم يتم اختيار صورة');
                          }
                        },
                );
              } else {
                return IconButton(
                  icon: Icon(
                    Icons.close,
                    size: 24.w,
                  ),
                  onPressed: state is AddStudentMessageLoading ? null : () => cubit.clearFile(),
                );
              }
            },
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(48.r),
            borderSide: BorderSide(
              color: DynamicColors.borderMediumGrey(context),
            ),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(48.r),
            borderSide: BorderSide(
              color: DynamicColors.borderMediumGrey(context),
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(48.r),
            borderSide: const BorderSide(
              color: AppColors.greenBrand,
            ),
          ),
        ),
      ),
    );
  }
}
