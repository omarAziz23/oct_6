import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/features/profile/data/models/lecture_schedule_model.dart';
import 'package:october_6/features/profile/presentation/views/lecture_schedule/widgets/lecture_schedult_bottom_sheet/lecture_schedule_bottom_sheet_list_view_item.dart';

class LectureScheduleBottomSheetListView extends StatelessWidget {
  const LectureScheduleBottomSheetListView({
    super.key,
    required this.daySubjects,
  });

  final List<DaySubject> daySubjects;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      itemBuilder: (context, index) {
        return LectureScheduleBottomSheetListViewItem(
          daySubject: daySubjects[index],
        );
      },
      separatorBuilder: (context, index) => 12.verticalSpace,
      itemCount: daySubjects.length,
    );
  }
}
