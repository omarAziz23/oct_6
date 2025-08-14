import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/features/study_hall/data/models/tabs/student_question_model.dart';
import 'package:october_6/features/study_hall/presentation/views/widgets/student_question/student_question_item.dart';

class StudentQuestionList extends StatelessWidget {
  const StudentQuestionList({super.key, required this.questions});

  final List<StudentQuestionModel> questions;

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: EdgeInsets.symmetric(vertical: 16.h),
      sliver: SliverList.separated(
        itemCount: questions.length,
        separatorBuilder: (context, index) => 10.verticalSpace,
        itemBuilder: (context, index) {
          return StudentQuestionItem(
            question: questions[index],
            index: index,
          );
        },
      ),
    );
  }
}
