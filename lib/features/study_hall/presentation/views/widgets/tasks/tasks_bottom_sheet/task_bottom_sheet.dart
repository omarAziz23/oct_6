import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/features/study_hall/data/models/tabs/task_model.dart';
import 'package:october_6/features/study_hall/presentation/manager/study_hall_cubit/study_hall_cubit.dart';
import 'package:october_6/features/study_hall/presentation/views/widgets/attachment_container.dart';
import 'package:october_6/features/study_hall/presentation/views/widgets/tasks/tasks_bottom_sheet/add_answer_button.dart';
import 'package:october_6/features/study_hall/presentation/views/widgets/tasks/tasks_bottom_sheet/task_answer_bloc_builder.dart';
import 'package:october_6/features/study_hall/presentation/views/widgets/tasks/tasks_bottom_sheet/task_bottom_sheet_content_header.dart';

class TaskBottomSheet extends StatelessWidget {
  const TaskBottomSheet({super.key, required this.task, required this.cubit});

  final TaskModel task;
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
          TaskBottomSheetContentHeader(
            task: task,
          ),
          Divider(
            height: 0,
            color: DynamicColors.background(context),
          ),
          Expanded(
            child: Padding(
              padding: EdgeInsets.all(16.r),
              child: SingleChildScrollView(
                child: Column(
                  spacing: 10.h,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (task.taskLocalDescription != null)
                      Column(
                        children: [
                          Text(
                            'محتوى المهمة',
                            style: TextStyles.styleH1Bold16(context),
                          ),
                          Text(
                            task.taskLocalDescription!,
                            style: TextStyles.styleSubtitleMedium14(
                              context,
                              color: DynamicColors.textParagraph(context),
                            ),
                          ),
                        ],
                      ),
                    Text(
                      'تحميل مرفقات المهمة',
                      style: TextStyles.styleH1Bold16(context),
                    ),
                    AttachmentContainer(
                      attachment: task.taskAttachment,
                      fileName: task.taskName,
                    ),
                    Text(
                      'اجابة المهمة',
                      style: TextStyles.styleH1Bold16(context),
                    ),
                    TaskAnswerBlocBuilder(
                      task: task,
                    ),
                  ],
                ),
              ),
            ),
          ),
          if (task.clientTaskAttachment == null)
            AddAnswerButton(
              task: task,
              cubit: cubit,
            ),
        ],
      ),
    );
  }
}
