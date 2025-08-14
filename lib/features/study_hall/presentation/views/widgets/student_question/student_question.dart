import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/features/study_hall/presentation/views/widgets/student_question/student_add_question_button.dart';
import 'package:october_6/features/study_hall/presentation/views/widgets/student_question/student_question_bloc_builder.dart';
import 'package:sliver_tools/sliver_tools.dart';

class StudentQuestion extends StatelessWidget {
  const StudentQuestion({super.key});



  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      sliver: MultiSliver(
        children: [
          16.verticalSpace,
          const AddQuestionButton(),
          const StudentQuestionBlocBuilder(),
        ],
      ),
    );
  }
}





