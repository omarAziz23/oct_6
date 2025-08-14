import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/features/quiz/views/widgets/quiz_completed/completed_quis_status.dart';
import 'package:october_6/features/quiz/views/widgets/quiz_completed/quiz_completed_button.dart';
import 'package:october_6/features/quiz/views/widgets/quiz_completed/quiz_details_and_status.dart';
import 'package:october_6/features/quiz/views/widgets/quiz_completed/quiz_info.dart';

class QuizCompletedBody extends StatelessWidget {
  const QuizCompletedBody({super.key});


  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Divider(
          color: DynamicColors.background(context),
          height: 1,
        ),
        Expanded(
          child: Padding(
            padding: EdgeInsets.all(16.r),
            child: Column(
              children: [
                const QuizInfo(),
                16.verticalSpace,
                const CompletedQuizStatus(),
                16.verticalSpace,
                const QuizDetails(),
                const Spacer(),
                const QuizCompletedButton(),
              ],
            ),
          ),
        )
      ],
    );
  }
}
