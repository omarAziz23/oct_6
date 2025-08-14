import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/widgets/app_gradient_text.dart';
import 'package:october_6/features/profile/data/models/lecture_schedule_model.dart';
import 'package:october_6/features/profile/presentation/manager/lecture_schedule/lecture_schedule_cubit.dart';
import 'package:october_6/features/profile/presentation/views/lecture_schedule/widgets/lecture_schedule_header.dart';
import 'package:october_6/features/profile/presentation/views/lecture_schedule/widgets/lecture_schedule_list_view.dart';
import 'package:october_6/features/profile/presentation/views/profile/widgets/empty_result.dart';
import 'package:sliver_tools/sliver_tools.dart';

class LectureScheduleBlocBuilder extends StatelessWidget {
  const LectureScheduleBlocBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LectureScheduleCubit, LectureScheduleState>(
      builder: (context, state) {
        switch (state) {
          case LectureScheduleLoading():
            return _buildLoading();
          case LectureScheduleSuccess():
            return _buildSuccess(context, state.lectureSchedule);
          case LectureScheduleFailure():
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
          child: CircularProgressIndicator(color: AppColors.greenBrand),
        ),
      ),
    );
  }

  Widget _buildSuccess(BuildContext context, LectureScheduleModel lectureSchedule) {
    return lectureSchedule.tableDays.isNotEmpty
        ? MultiSliver(
            children: [
              Row(
                children: [
                  SvgPicture.asset(
                    AppSvgs.documentColored,
                    width: 20.w,
                    height: 20.h,
                  ),
                  8.horizontalSpace,
                  Expanded(
                    child: AppGradientText(
                      text: lectureSchedule.tableName,
                      style: TextStyles.styleH1Bold14(context),
                    ),
                  ),
                ],
              ),
              const LectureScheduleHeader(),
              LectureScheduleListView(lectureSchedule: lectureSchedule),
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
