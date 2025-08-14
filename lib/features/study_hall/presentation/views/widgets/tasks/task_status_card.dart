import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/helpers/helper_methods.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/features/study_hall/data/models/tabs/task_model.dart';
import 'package:october_6/features/study_hall/presentation/views/widgets/tasks/task_status_badge.dart';

class TaskStatusCard extends StatelessWidget {
  const TaskStatusCard({
    super.key,
    required this.task,
  });

  final TaskModel task;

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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  task.taskName,
                  style: TextStyles.styleH1Bold14(context),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              TaskStatusBadge(
                status: task.clientTaskAttachment != null
                    ? TaskStatus.answerSent
                    : TaskStatus.pending,
              ),
            ],
          ),
          4.verticalSpace,
          Row(
            spacing: 4.w,
            children: [
              Text(
                'تاريخ المهمة : ${formatDate(task.creationDate)}',
                style: TextStyles.styleSubtitleMedium12(
                  context,
                  color: AppColors.disabled,
                ),
              ),
              CircleAvatar(
                radius: 2.r,
                backgroundColor: DynamicColors.borderMediumGrey(context),
              ),
              Text(
                'رقم المهمة : #${task.taskCode}',
                style: TextStyles.styleSubtitleMedium12(
                  context,
                  color: AppColors.disabled,
                ),
              ),
            ],
          ),
          if (task.taskLocalDescription != null)
            Column(
              children: [
                8.verticalSpace,
                Text(
                  task.taskLocalDescription!,
                  style: TextStyles.styleSubtitleMedium14(
                    context,
                    color: DynamicColors.textParagraph(context),
                  ),
                  textAlign: TextAlign.start,
                ),
              ],
            )
        ],
      ),
    );
  }
}
