import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/widgets/app_shimmer.dart';
import 'package:october_6/features/study_hall/data/models/tabs/task_model.dart';
import 'package:october_6/features/study_hall/presentation/manager/study_hall_cubit/study_hall_cubit.dart';
import 'package:october_6/features/study_hall/presentation/views/widgets/tasks/tasks_list.dart';

class TasksBlocBuilder extends StatelessWidget {
  const TasksBlocBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<StudyHallCubit, StudyHallState>(
      builder: (context, state) {
        switch (state) {
          case TasksLoading():
            return _buildLoading();
          case TasksSuccess():
            return _buildSuccess(context, state.tasks);
          case TasksFailure():
            return _buildFailure(context, state.errorMessage);
          default:
            return const SizedBox.shrink();
        }
      },
    );
  }

  Widget _buildLoading() {
    return SliverPadding(
      padding: EdgeInsets.symmetric(vertical: 16.h),
      sliver: SliverList.separated(
        itemBuilder: (context, index) {
          return AppShimmer(
            height: 115.h,
            borderRadius: BorderRadius.circular(8.r),
          );
        },
        separatorBuilder: (context, index) => 8.verticalSpace,
        itemCount: 16,
      ),
    );
  }

  Widget _buildSuccess(BuildContext context, List<TaskModel> tasks) {
    return tasks.isNotEmpty
        ? TasksList(tasks: tasks)
        : SliverFillRemaining(
            hasScrollBody: false,
            child: Center(
              child: Text(
                'لا يوجد مهام',
                style: TextStyles.styleH1Bold16(context),
                textAlign: TextAlign.center,
              ),
            ),
          );
  }

  Widget _buildFailure(BuildContext context, String errorMessage) {
    return SliverFillRemaining(
      hasScrollBody: false,
      child: Center(
        child: Text(
          errorMessage,
          style: TextStyles.styleH1Bold16(context),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
