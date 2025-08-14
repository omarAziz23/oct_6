import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/widgets/bottom_sheet_handle.dart';
import 'package:october_6/features/profile/data/models/exam_schedule_model.dart';
import 'package:october_6/features/profile/presentation/views/exams_schedule/widgets/exams_schedult_bottom_sheet/exam_schedule_bottom_sheet_list.dart';
import 'package:october_6/features/profile/presentation/views/exams_schedule/widgets/exams_schedult_bottom_sheet/exams_schedule_bottom_sheet_header.dart';

class ExamsScheduleBottomSheet extends StatelessWidget {
  const ExamsScheduleBottomSheet({
    super.key,
    required this.dayExams,
    required this.examSchedule,
  });

  final List<ExamEntry> dayExams;
  final ExamScheduleModel examSchedule;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: DynamicColors.backgroundCard(context),
        borderRadius: BorderRadius.horizontal(
          left: Radius.circular(16.r),
          right: Radius.circular(16.r),
        ),
      ),
      child: Padding(
        padding: EdgeInsets.all(16.r),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const BottomSheetHandle(margin: EdgeInsets.zero),
            8.verticalSpace,
            ExamsScheduleBottomSheetHeader(
              examSchedule: examSchedule,
            ),
            16.verticalSpace,
            dayExams.isEmpty
                ? Expanded(
                    child: Center(
                      child: Text(
                        'لا يوجد مواعيد لهذا اليوم',
                        style: TextStyles.styleH1Bold16(context),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  )
                : Expanded(
                    child: ExamScheduleBottomSheetList(
                      dayExamSchedule: dayExams,
                    ),
                  ),
          ],
        ),
      ),
    );
  }
}
