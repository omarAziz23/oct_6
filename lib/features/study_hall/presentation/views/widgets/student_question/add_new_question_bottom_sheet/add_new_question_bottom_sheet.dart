import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/features/study_hall/presentation/manager/study_hall_cubit/study_hall_cubit.dart';
import 'package:october_6/features/study_hall/presentation/views/widgets/student_question/add_new_question_bottom_sheet/add_new_question_bottom_sheet_header.dart';
import 'package:october_6/features/study_hall/presentation/views/widgets/student_question/add_new_question_bottom_sheet/add_new_question_button.dart';
import 'package:october_6/features/study_hall/presentation/views/widgets/student_question/add_new_question_bottom_sheet/pick_question_file_bloc_builder.dart';
import 'package:october_6/features/study_hall/presentation/views/widgets/student_question/add_new_question_bottom_sheet/question_form.dart';

class AddNewQuestionBottomSheet extends StatelessWidget {
  const AddNewQuestionBottomSheet({super.key, required this.cubit, });

  final StudyHallCubit cubit;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: DynamicColors.backgroundCard(context),
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(16.r),
        ),
      ),
      child: Column(
        children: [
          const AddNewQuestionBottomSheetHeader(),
          Divider(
            height: 0,
            color: DynamicColors.background(context),
          ),
          Expanded(
            child: Padding(
              padding: EdgeInsets.all(16.r),
              child: SingleChildScrollView(
                child: Column(
                  spacing: 8.h,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'سؤال جديد',
                      style: TextStyles.styleSubtitleMedium14(context),
                    ),
                    const QuestionForm(),
                    const PickQuestionFileBlocBuilder(),
                  ],
                ),
              ),
            ),
          ),
          AddNewQuestionButton(
            parentCubit: cubit,
          ),
        ],
      ),
    );
  }
}
