import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/features/study_hall/presentation/views/widgets/tasks/task_status_badge.dart';

class FilterStatusBadge extends StatelessWidget {
  const FilterStatusBadge({
    super.key,
    required this.status,
  });

  final TaskStatus status;

  @override
  Widget build(BuildContext context) {
    final String text;
    final Color textColor;

    switch (status) {
      case TaskStatus.newTask:
        text = 'جديد';
        textColor = const Color(0xFF0073C6);
        break;
      case TaskStatus.pending:
        text = 'قيد الانتظار';
        textColor = const Color(0xFF8F7800);
        break;
      case TaskStatus.answerSent:
        text = 'تم ارفاق اجابة';
        textColor = const Color(0xFF3C8505);
        break;
      case TaskStatus.notPassed:
        text = 'لم يتم الاجتياز';
        textColor = const Color(0xFF8F7800);
        break;
      case TaskStatus.passed:
        text = 'تم الاجتياز';
        textColor = const Color(0xFF3C8505);
        break;
    }

    return Container(
      padding: EdgeInsets.all(3.r),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: textColor),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            text,
            style: TextStyles.styleSubtitleMedium12(context, color: textColor),
          ),
          4.horizontalSpace,
          SvgPicture.asset(
            AppSvgs.closeCircle,
            fit: BoxFit.scaleDown,
            height: 16.h,
            width: 16.w,
            colorFilter: ColorFilter.mode(textColor, BlendMode.srcIn),
          ),
        ],
      ),
    );
  }
}
