import 'package:flutter/material.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/features/profile/data/models/lecture_schedule_model.dart';
import 'package:october_6/features/profile/presentation/views/lecture_schedule/widgets/lecture_schedule_list_view_item.dart';
import 'package:october_6/features/profile/presentation/views/lecture_schedule/widgets/lecture_schedult_bottom_sheet/lecture_schedule_bottom_sheet.dart';

class LectureScheduleListView extends StatelessWidget {
  const LectureScheduleListView({
    super.key,
    required this.lectureSchedule,
  });

  final LectureScheduleModel lectureSchedule;

  @override
  Widget build(BuildContext context) {
    return SliverList.builder(
      itemBuilder: (context, index) {
        return InkWell(
          onTap: () {
            showModalBottomSheet(
              context: context,
              elevation: 0,
              backgroundColor: DynamicColors.backgroundCard(context),
              isScrollControlled: true,
              useSafeArea: true,
              builder: (context) {
                return LectureScheduleBottomSheet(
                  daySchedule: lectureSchedule.tableDays[index],
                );
              },
            );
          },
          child: LectureScheduleListViewItem(
            lectureSchedule: lectureSchedule,
            daySchedule: lectureSchedule.tableDays[index],
          ),
        );
      },
      itemCount: lectureSchedule.tableDays.length,
    );
  }
}
