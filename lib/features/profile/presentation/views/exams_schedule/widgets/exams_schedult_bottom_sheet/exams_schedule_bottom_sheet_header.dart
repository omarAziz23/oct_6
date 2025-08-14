import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:october_6/core/helpers/extensions.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/features/profile/data/models/exam_schedule_model.dart';

class ExamsScheduleBottomSheetHeader extends StatelessWidget {
  const ExamsScheduleBottomSheetHeader({
    super.key,
    required this.examSchedule,
  });

  final ExamScheduleModel examSchedule;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            examSchedule.name,
            style: TextStyles.styleH1Bold16(context),
          ),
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
