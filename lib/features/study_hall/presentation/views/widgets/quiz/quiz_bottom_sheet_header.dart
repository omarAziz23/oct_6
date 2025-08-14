import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/helpers/extensions.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/widgets/bottom_sheet_handle.dart';
import 'package:october_6/features/study_hall/data/models/tabs/quizzes_model.dart';
import 'package:october_6/features/study_hall/presentation/views/widgets/tasks/task_status_badge.dart';

class QuizBottomSheetHeader extends StatelessWidget {
  const QuizBottomSheetHeader({
    super.key,
    required this.quiz,
  });

  final QuizzesModel quiz;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        BottomSheetHandle(
          margin: EdgeInsets.only(
            top: 16.h,
          ),
        ),
        Padding(
          padding: EdgeInsets.all(16.r),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            // Aligns content to the left
            children: [
              GestureDetector(
                onTap: () => context.pop(),
                child: Row(
                  children: [
                    Icon(
                      Icons.arrow_back_rounded,
                      color: DynamicColors.icon(context),
                      size: 24.r,
                    ),
                    8.horizontalSpace,
                    Expanded(
                      child: Text(
                        quiz.quizName,
                        style: TextStyles.styleH1Bold16(context),
                      ),
                    ),
                    Column(
                      children: [
                        TaskStatusBadge(
                          status: quizStatus(),
                        ),
                        8.verticalSpace,
                        if (quiz.successPercentage != 0)
                          Text(
                            '${quiz.successPercentage}%',
                            style: TextStyles.styleH1Bold16(context),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    spacing: 4.w,
                    children: [
                      Text(
                        'تاريخ الاضافة : 2025-02-01',
                        style: TextStyles.styleSubtitleMedium12(
                          context,
                          color: AppColors.disabled,
                        ),
                      ),
                      CircleAvatar(
                        radius: 2.r,
                        backgroundColor:
                            DynamicColors.borderMediumGrey(context),
                      ),
                      Text(
                        'رقم الكويز : #${quiz.quizId}',
                        style: TextStyles.styleSubtitleMedium12(
                          context,
                          color: AppColors.disabled,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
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
