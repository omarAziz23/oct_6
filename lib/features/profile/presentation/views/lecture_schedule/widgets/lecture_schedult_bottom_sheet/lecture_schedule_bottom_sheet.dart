import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/widgets/bottom_sheet_handle.dart';
import 'package:october_6/features/profile/data/models/lecture_schedule_model.dart';
import 'package:october_6/features/profile/presentation/views/lecture_schedule/widgets/lecture_schedult_bottom_sheet/lecture_schedule_bottom_sheet_header.dart';
import 'package:october_6/features/profile/presentation/views/lecture_schedule/widgets/lecture_schedult_bottom_sheet/lecture_schedule_bottom_sheet_list_view.dart';

class LectureScheduleBottomSheet extends StatelessWidget {
  const LectureScheduleBottomSheet({super.key, required this.daySchedule});

  final TableDay daySchedule;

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
            LectureScheduleBottomSheetHeader(
              daySchedule: daySchedule,
            ),
            16.verticalSpace,
            daySchedule.daySubjects.isEmpty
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
                    child: LectureScheduleBottomSheetListView(
                      daySubjects: daySchedule.daySubjects,
                    ),
                  ),
          ],
        ),
      ),
    );
  }
}
