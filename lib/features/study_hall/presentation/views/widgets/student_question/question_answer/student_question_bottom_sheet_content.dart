import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/features/study_hall/presentation/views/widgets/student_question/question_answer/question_answer_bloc_builder.dart';
import 'package:october_6/features/study_hall/presentation/views/widgets/student_question/question_answer/student_question_bottom_sheet_header.dart';

class StudentQuestionBottomSheetContent extends StatelessWidget {
  const StudentQuestionBottomSheetContent({
    super.key,
  });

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
          const StudentQuestionBottomSheetHeader(),
          Divider(
            height: 0,
            color: DynamicColors.background(context),
          ),
          const Expanded(child: QuestionAnswerBlocBuilder()),
        ],
      ),
    );
  }
}
