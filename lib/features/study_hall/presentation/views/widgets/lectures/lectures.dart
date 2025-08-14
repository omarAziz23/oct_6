import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/features/study_hall/data/models/tabs/lectures_model.dart';
import 'package:october_6/features/study_hall/presentation/views/widgets/lectures/lectures_media.dart';
import 'package:october_6/features/study_hall/presentation/views/widgets/lectures/lectures_time_line.dart';
import 'package:sliver_tools/sliver_tools.dart';

class Lectures extends StatelessWidget {
  const Lectures({super.key, required this.lectures});

  final List<LectureModel> lectures;

  @override
  Widget build(BuildContext context) {
    return MultiSliver(
      children: [
        16.verticalSpace,
        LecturesTimeLine(
          lectures: lectures,
        ),
        SliverFillRemaining(
          hasScrollBody: false,
          fillOverscroll: false,
          child: LecturesMedia(
            lectures: lectures,
          ),
        ),
      ],
    );
  }
}

