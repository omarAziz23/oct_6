import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/widgets/bullet_text_list.dart';
import 'package:october_6/features/profile/data/models/lecture_schedule_model.dart';

class LectureScheduleListViewItem extends StatelessWidget {
  const LectureScheduleListViewItem({
    super.key,
    required this.lectureSchedule,
    required this.daySchedule,
  });

  final TableDay daySchedule;

  final LectureScheduleModel lectureSchedule;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        vertical: 12.h,
        horizontal: 14.w,
      ),
      decoration: BoxDecoration(
        color: DynamicColors.backgroundCard(context),
        border: Border(
          bottom: BorderSide(
            color: DynamicColors.borderRegular(context),
          ),
          left: BorderSide(
            color: DynamicColors.borderRegular(context),
          ),
          right: BorderSide(
            color: DynamicColors.borderRegular(context),
          ),
        ),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 72.w,
            child: Text(
              daySchedule.day,
              style: TextStyles.styleParagraphRegular12(context),
            ),
          ),
          Expanded(
            child: BulletTextList(
              texts: daySchedule.daySubjects.isNotEmpty
                  ? daySchedule.daySubjects.map((item) => item.subject.trim()).toList()
                  : [
                      'لا يوجد محاضرات اليوم',
                    ],
              bulletTextStyle: TextStyles.styleParagraphRegular12(context),
            ),
          ),
          SizedBox(
            width: 64.w,
            child: SvgPicture.asset(
              AppSvgs.eye,
              colorFilter: ColorFilter.mode(
                DynamicColors.iconsParagraph(context),
                BlendMode.srcIn,
              ),
            ),
          )
        ],
      ),
    );
  }
}
