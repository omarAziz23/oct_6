import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/features/study_hall/data/models/tabs/meeting_model.dart';

import 'live_lectures_list_item.dart';

class LiveLectures extends StatelessWidget {
  const LiveLectures({super.key, required this.meetings});

  final List<MeetingModel> meetings;

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: EdgeInsets.all(16.r),
      sliver: SliverList.separated(
        itemCount: meetings.length,
        itemBuilder: (context, index) {
          return LiveLecturesListItem(
            index: index,
            meeting: meetings[index],
          );
        },
        separatorBuilder: (context, index) => 8.verticalSpace,
      ),
    );
  }
}
