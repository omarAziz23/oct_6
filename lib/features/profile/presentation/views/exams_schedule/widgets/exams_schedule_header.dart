import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/features/profile/presentation/manager/exam_schedule_cubit/exam_schedule_cubit.dart';

class ExamsScheduleHeader extends StatelessWidget {
  const ExamsScheduleHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: DynamicColors.background(context),
        border: Border.all(
          color: DynamicColors.borderRegular(context),
        ),
      ),
      padding: EdgeInsets.symmetric(
        vertical: 12.h,
        horizontal: 16.w,
      ),
      margin: EdgeInsets.only(top: 16.h),
      child: Row(
        children: [
          Expanded(
            child: Text(
              'اليوم',
              style: TextStyles.styleH1Bold16(context),
            ),
          ),
          Expanded(
            child: Text(
              'التاريخ',
              style: TextStyles.styleH1Bold16(context),
            ),
          ),
          SizedBox(
            width: 64.w,
            child: BlocBuilder<ExamScheduleCubit, ExamScheduleState>(
              builder: (context, state) {
                final isPaginated = state is ExamScheduleSuccess;
                final currentPage = isPaginated ? state.currentPage : 0;
                final totalItems = isPaginated ? state.totalItems : 0;
                final pageSize = isPaginated ? state.pageSize : 1;
                final maxPage = (totalItems - 1) ~/ pageSize;
                return Row(
                  spacing: 8.w,
                  children: [
                    Opacity(
                      opacity: currentPage > 0 ? 1.0 : 0.5,
                      child: GestureDetector(
                        onTap: currentPage > 0
                            ? () =>
                                context.read<ExamScheduleCubit>().previousPage()
                            : null,
                        child: Container(
                          padding: EdgeInsets.all(6.r),
                          decoration: BoxDecoration(
                            color: DynamicColors.backgroundCard(context),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.arrow_back_ios_rounded,
                            color: DynamicColors.icon(context),
                            size: 16.sp,
                          ),
                        ),
                      ),
                    ),
                    Opacity(
                      opacity: currentPage < maxPage ? 1.0 : 0.5,
                      child: GestureDetector(
                        onTap: currentPage < maxPage
                            ? () => context.read<ExamScheduleCubit>().nextPage()
                            : null,
                        child: Container(
                          padding: EdgeInsets.all(6.r),
                          decoration: BoxDecoration(
                            color: DynamicColors.backgroundCard(context),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.arrow_forward_ios_rounded,
                            color: DynamicColors.icon(context),
                            size: 16.sp,
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
