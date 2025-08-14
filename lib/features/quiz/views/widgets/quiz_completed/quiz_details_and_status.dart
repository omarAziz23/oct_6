import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/features/quiz/views/manager/quiz_cubit/quiz_cubit.dart';
import 'package:october_6/features/study_hall/presentation/views/widgets/quiz/quiz_details_row.dart';
import 'package:october_6/features/study_hall/presentation/views/widgets/tasks/task_status_badge.dart';

class QuizDetails extends StatelessWidget {
  const QuizDetails({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final QuizCubit cubit = context.read<QuizCubit>();
    return Column(
      spacing: 16.h,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        QuizDetailsRow(
          svg: AppSvgs.timer,
          title: 'مدة الكويز',
          content: '${cubit.formattedAnswerDuration} دقيقة',
        ),
        QuizDetailsRow(
          svg: AppSvgs.taskSquare,
          title: 'عدد الإجابات الصحيحة',
          content: '${cubit.quiz.quizQuestions.length} / ${cubit.calculateCorrectAnswers()}',
        ),
        Row(
          children: [
            Expanded(
              child: QuizDetailsRow(
                svg: AppSvgs.chart,
                title: 'نتيجة الكويز',
                content: '% ${cubit.calculateQuizPercentage().toStringAsFixed(0)} ',
              ),
            ),
            10.horizontalSpace,
            TaskStatusBadge(
              status: cubit.calculateQuizPercentage() >= 50
                  ? TaskStatus.passed
                  : TaskStatus.notPassed,
            ),
          ],
        ),
      ],
    );
  }
}
