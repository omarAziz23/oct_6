import 'package:flutter/material.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/features/profile/data/models/exam_schedule_model.dart';
import 'package:october_6/features/profile/presentation/views/exams_schedule/widgets/exams_schedule_list_view_item.dart';
import 'package:october_6/features/profile/presentation/views/exams_schedule/widgets/exams_schedult_bottom_sheet/exams_schedule_bottom_sheet.dart';

class ExamsScheduleListView extends StatelessWidget {
  const ExamsScheduleListView({
    super.key,
    required this.examSchedule,
  });

  final List<ExamScheduleModel> examSchedule;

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
                return ExamsScheduleBottomSheet(
                  dayExams: examSchedule[index].dayExams,
                  examSchedule: examSchedule[index],
                );
              },
            );
          },
          child: ExamsScheduleListViewItem(
            examSchedule: examSchedule[index],
          ),
        );
      },
      itemCount: examSchedule.length,
    );
  }
}
