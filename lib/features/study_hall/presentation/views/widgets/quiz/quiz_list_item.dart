import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/features/study_hall/data/models/tabs/quizzes_model.dart';
import 'package:october_6/features/study_hall/presentation/views/widgets/tasks/task_status_badge.dart';

class QuizListItem extends StatelessWidget {
  const QuizListItem({
    super.key,
    required this.quiz,
  });

  final QuizzesModel quiz;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(
          color: DynamicColors.border(context),
        ),
        borderRadius: BorderRadius.circular(8.r),
      ),
      padding: EdgeInsets.all(8.r),
      child: Column(
        children: [
          Row(
            children: [
              Text(
                'رقم الكويز : #${quiz.quizId}',
                style: TextStyles.styleSubtitleMedium12(
                  context,
                  color: AppColors.disabled,
                ),
              ),
              const Spacer(),
              Text(
                '${quiz.successPercentage}%',
                style: TextStyles.styleH1Bold16(context),
              ),
              16.horizontalSpace,
              TaskStatusBadge(
                status: quizStatus(),
              ),
            ],
          ),
          8.verticalSpace,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  quiz.quizName,
                  style: TextStyles.styleH1Bold14(context),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Column(
                children: [
                  Text(
                    'تاريخ الاضافة',
                    style: TextStyles.styleSubtitleMedium12(
                      context,
                      color: AppColors.disabled,
                    ),
                  ),
                  Text(
                    '2025-02-01',
                    style: TextStyles.styleSubtitleMedium12(
                      context,
                      color: AppColors.disabled,
                    ),
                  ),
                ],
              )
            ],
          )
        ],
      ),
    );
  }

  TaskStatus quizStatus() {
    switch (quiz.quizStatus.name) {
      case 'Passed':
        return TaskStatus.passed;
      case 'New':
        return TaskStatus.newTask;
      default:
        return TaskStatus.notPassed;
    }
  }
}
