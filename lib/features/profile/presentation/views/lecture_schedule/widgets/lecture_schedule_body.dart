import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/features/profile/presentation/views/lecture_schedule/widgets/lecture_schedule_bloc_builder.dart';

class LectureScheduleBody extends StatelessWidget {
  const LectureScheduleBody({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Divider(color: DynamicColors.background(context), height: 2.h),
        ),
        SliverPadding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
          sliver: const LectureScheduleBlocBuilder(),
        ),
      ],
    );
  }
}
