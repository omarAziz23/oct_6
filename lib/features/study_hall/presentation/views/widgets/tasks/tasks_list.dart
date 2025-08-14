import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/di/service_locator.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/features/study_hall/data/models/tabs/task_model.dart';
import 'package:october_6/features/study_hall/presentation/manager/study_hall_cubit/study_hall_cubit.dart';
import 'package:october_6/features/study_hall/presentation/views/widgets/tasks/task_status_card.dart';
import 'package:october_6/features/study_hall/presentation/views/widgets/tasks/tasks_bottom_sheet/task_bottom_sheet.dart';

class TasksList extends StatelessWidget {
  const TasksList({
    super.key,
    required this.tasks,
  });

  final List<TaskModel> tasks;

  @override
  Widget build(BuildContext context) {
    final StudyHallCubit cubit = context.read<StudyHallCubit>();
    return SliverPadding(
      padding: EdgeInsets.symmetric(
        vertical: 16.h,
      ),
      sliver: SliverList.separated(
        itemBuilder: (context, index) {
          return InkWell(
            borderRadius: BorderRadius.circular(8.r),
            onTap: () {
              showModalBottomSheet(
                context: context,
                useSafeArea: true,
                isScrollControlled: true,
                elevation: 0,
                backgroundColor: DynamicColors.backgroundCard(context),
                builder: (context) {
                  return BlocProvider(
                    create: (context) => getIt.get<StudyHallCubit>(),
                    child: TaskBottomSheet(
                      task: tasks[index],
                      cubit: cubit,
                    ),
                  );
                },
              );
            },
            child: TaskStatusCard(
              task: tasks[index],
            ),
          );
        },
        separatorBuilder: (context, index) => 8.verticalSpace,
        itemCount: tasks.length,
      ),
    );
  }
}
