import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/features/profile/data/models/exam_schedule_model.dart';
import 'package:october_6/features/profile/presentation/views/exams_schedule/widgets/exams_schedult_bottom_sheet/exam_schedule_bottom_sheet_list_item.dart';

class ExamScheduleBottomSheetList extends StatelessWidget {
  const ExamScheduleBottomSheetList({
    super.key,
    required this.dayExamSchedule,
  });

  final List<ExamEntry> dayExamSchedule;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      itemBuilder: (context, index) {
        return ExamScheduleBottomSheetListItem(
          dayExam: dayExamSchedule[index],
        );
      },
      separatorBuilder: (context, index) => 12.verticalSpace,
      itemCount: dayExamSchedule.length,
    );
  }
}
