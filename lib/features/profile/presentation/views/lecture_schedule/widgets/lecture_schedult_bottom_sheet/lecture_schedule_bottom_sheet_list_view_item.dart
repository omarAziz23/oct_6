import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/features/profile/data/models/lecture_schedule_model.dart';

class LectureScheduleBottomSheetListViewItem extends StatelessWidget {
  const LectureScheduleBottomSheetListViewItem({
    super.key,
    required this.daySubject,
  });

  final DaySubject daySubject;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: DynamicColors.borderRegular(context),
        ),
      ),
      child: Column(
        spacing: 8.h,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            spacing: 8.w,
            children: [
              SvgPicture.asset(AppSvgs.documentColored),
              Text(
                daySubject.subject,
                style: TextStyles.styleH1Bold14(
                  context,
                  color: AppColors.disabled,
                ),
              )
            ],
          ),
          Row(
            spacing: 8.w,
            children: [
              SvgPicture.asset(AppSvgs.clockColored),
              Text(
                '${daySubject.from} - ${daySubject.to}',
                style: TextStyles.styleH1Bold14(
                  context,
                  color: AppColors.disabled,
                ),
              )
            ],
          ),
          Row(
            spacing: 8.w,
            children: [
              SvgPicture.asset(AppSvgs.locationColored),
              Text(
                'المكان : ',
                style: TextStyles.styleH1Bold14(
                  context,
                  color: AppColors.disabled,
                ),
              ),
              Text(
                daySubject.chamber,
                style: TextStyles.styleH1Bold14(context),
              )
            ],
          ),
          if (daySubject.notes.isNotEmpty)
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 8.h,
              children: [
                Text(
                  'الملاحظات',
                  style: TextStyles.styleSubtitleMedium14(context),
                ),
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(
                    vertical: 12.h,
                    horizontal: 16.w,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4.r),
                    border: Border.all(
                      color: DynamicColors.borderDarkGrey(context),
                    ),
                  ),
                  child: Text(
                    daySubject.notes,
                    style: TextStyles.styleParagraphRegular12(context),
                  ),
                ),
              ],
            )
        ],
      ),
    );
  }
}
