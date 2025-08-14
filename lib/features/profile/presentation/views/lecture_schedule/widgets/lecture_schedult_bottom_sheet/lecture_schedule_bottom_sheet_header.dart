import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:october_6/core/helpers/extensions.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/features/profile/data/models/lecture_schedule_model.dart';

class LectureScheduleBottomSheetHeader extends StatelessWidget {
  const LectureScheduleBottomSheetHeader({
    super.key,
    required this.daySchedule,
  });

  final TableDay daySchedule;

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 16.w,
      children: [
        SvgPicture.asset(
          AppSvgs.calendarColored,
        ),
        Text(
          daySchedule.day,
          style: TextStyles.styleH1Bold16(context),
        ),
        const Spacer(),
        GestureDetector(
          onTap: () => context.pop(),
          child: SvgPicture.asset(
            AppSvgs.closeCircle,
            colorFilter: ColorFilter.mode(
              DynamicColors.icon(context),
              BlendMode.srcIn,
            ),
          ),
        ),
      ],
    );
  }
}
