import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/helpers/extensions.dart';
import 'package:october_6/core/helpers/helper_methods.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/widgets/bottom_sheet_handle.dart';
import 'package:october_6/features/study_hall/data/models/tabs/task_model.dart';
import 'package:october_6/features/study_hall/presentation/views/widgets/tasks/task_status_badge.dart';

class TaskBottomSheetContentHeader extends StatelessWidget {
  const TaskBottomSheetContentHeader({
    super.key,
    required this.task,
  });

  final TaskModel task;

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
            children: [
              GestureDetector(
                onTap: () => context.pop(),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.arrow_back_rounded,
                      color: DynamicColors.icon(context),
                      size: 24.r,
                    ),
                    8.horizontalSpace,
                    Expanded(
                      child: Text(
                        task.taskName,
                        style: TextStyles.styleH1Bold16(
                          context,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              8.verticalSpace,
              Row(
                spacing: 8.w,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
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
                        backgroundColor:
                            DynamicColors.borderMediumGrey(context),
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
                  Flexible(
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: TaskStatusBadge(
                        status: task.clientTaskAttachment != null
                            ? TaskStatus.answerSent
                            : TaskStatus.pending,
                      ),
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      ],
    );
  }
}
