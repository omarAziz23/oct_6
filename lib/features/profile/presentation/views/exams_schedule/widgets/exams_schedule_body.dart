import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/features/profile/presentation/views/exams_schedule/widgets/exam_schedule_bloc_builder.dart';

class ExamsScheduleBody extends StatelessWidget {
  const ExamsScheduleBody({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Divider(
            color: DynamicColors.background(context),
            height: 2.h,
          ),
        ),
        SliverPadding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          sliver: const ExamScheduleBlocBuilder(),
        ),
      ],
    );
  }
}
