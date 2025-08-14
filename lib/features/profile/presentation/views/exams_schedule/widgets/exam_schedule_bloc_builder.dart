import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/features/profile/data/models/exam_schedule_model.dart';
import 'package:october_6/features/profile/presentation/manager/exam_schedule_cubit/exam_schedule_cubit.dart';
import 'package:october_6/features/profile/presentation/views/exams_schedule/widgets/exams_schedule_header.dart';
import 'package:october_6/features/profile/presentation/views/exams_schedule/widgets/exams_schedule_list_view.dart';
import 'package:october_6/features/profile/presentation/views/profile/widgets/empty_result.dart';
import 'package:sliver_tools/sliver_tools.dart';

class ExamScheduleBlocBuilder extends StatelessWidget {
  const ExamScheduleBlocBuilder({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ExamScheduleCubit, ExamScheduleState>(
      builder: (context, state) {
        switch (state) {
          case ExamScheduleLoading():
            return _buildLoading();
          case ExamScheduleSuccess():
            return _buildSuccess(context, state.examSchedule);
          case ExamScheduleFailure():
            return _buildFailure(context, state.errorMessage);
          default:
            return const SizedBox.shrink();
        }
      },
    );
  }

  Widget _buildLoading() {
    return SliverFillRemaining(
      hasScrollBody: false,
      child: Padding(
        padding: EdgeInsets.all(16.r),
        child: const Center(
          child: CircularProgressIndicator(
            color: AppColors.greenBrand,
          ),
        ),
      ),
    );
  }

  Widget _buildSuccess(BuildContext context, List<ExamScheduleModel> examSchedule) {
    return examSchedule.isNotEmpty
        ? MultiSliver(
            children: [
              const ExamsScheduleHeader(),
              ExamsScheduleListView(
                examSchedule: examSchedule,
              ),
            ],
          )
        : const EmptyResultSliver(
            title: 'لا توجد نتائج',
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
