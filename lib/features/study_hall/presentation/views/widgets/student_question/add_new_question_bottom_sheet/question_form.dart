import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/features/study_hall/presentation/manager/study_hall_cubit/study_hall_cubit.dart';

class QuestionForm extends StatelessWidget {
  const QuestionForm({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final StudyHallCubit cubit = context.read<StudyHallCubit>();
    return Form(
      key: cubit.questionFormKey,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      child: TextFormField(
        validator: (value) {
          if (value == null || value.trim().isEmpty) {
            return 'يرجى كتابة السؤال';
          }
          return null;
        },
        style: TextStyles.styleParagraphRegular14(context),
        cursorColor: AppColors.greenBrand,
        maxLines: 5,
        controller: cubit.questionController,
        decoration: InputDecoration(
          hintText: 'اكتب سؤالك هنا',
          hintStyle: TextStyles.styleParagraphRegular14(
            context,
            color: AppColors.disabled,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(4.r),
            borderSide: BorderSide(
              color: DynamicColors.borderDarkGrey(context),
            ),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(4.r),
            borderSide: BorderSide(
              color: DynamicColors.borderDarkGrey(context),
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(4.r),
            borderSide: const BorderSide(
              color: AppColors.greenBrand,
            ),
          ),
        ),
      ),
    );
  }
}
