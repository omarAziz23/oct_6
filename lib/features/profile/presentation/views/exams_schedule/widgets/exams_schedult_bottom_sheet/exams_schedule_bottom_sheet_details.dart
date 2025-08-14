import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';

class ExamsScheduleBottomSheetDetails extends StatelessWidget {
  const ExamsScheduleBottomSheetDetails({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 8.h,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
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
              'معمل (1)',
              style: TextStyles.styleH1Bold14(context),
            )
          ],
        ),
        Row(
          spacing: 8.w,
          children: [
            SvgPicture.asset(AppSvgs.calendarColored),
            Text(
              'الاحد - 02/02/2025',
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
              '07:00 PM - 05:00 PM',
              style: TextStyles.styleH1Bold14(
                context,
                color: AppColors.disabled,
              ),
              textDirection: TextDirection.ltr,
            )
          ],
        ),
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
            'يرجى عدم التاخير و الحضور فى الموعد المحدد',
            style: TextStyles.styleParagraphRegular12(context),
          ),
        )
      ],
    );
  }
}
