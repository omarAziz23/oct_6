import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/core/resources/styles.dart';

enum TaskStatus { newTask, pending, answerSent, notPassed, passed }

class TaskStatusBadge extends StatelessWidget {
  final TaskStatus status;

  const TaskStatusBadge({
    super.key,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    // تحديد النص، اللون والأيقونة بناء على الحالة
    final String text;
    final Color textColor;
    final Color backgroundColor;
    final String svg;

    switch (status) {
      case TaskStatus.newTask:
        text = 'جديد';
        textColor = const Color(0xFF0073C6);
        backgroundColor = const Color(0xFFCBE9FF);
        svg = AppSvgs.calendar;
        break;
      case TaskStatus.pending:
        text = 'قيد الانتظار';
        textColor = const Color(0xFF8F7800);
        backgroundColor = const Color(0xFFFFF5C3);
        svg = AppSvgs.clock;
        break;
      case TaskStatus.answerSent:
        text = 'تم ارفاق اجابة';
        textColor = const Color(0xFF3C8505);
        backgroundColor = const Color(0xFFC3E6CD);
        svg = AppSvgs.checkMark;
        break;
      case TaskStatus.notPassed:
        text = 'لم يتم الاجتياز';
        textColor = const Color(0xFF8F7800);
        backgroundColor = const Color(0xFFFFF5C3);
        svg = AppSvgs.clock;
        break;
      case TaskStatus.passed:
        text = 'تم الاجتياز';
        textColor = const Color(0xFF3C8505);
        backgroundColor = const Color(0xFFC3E6CD);
        svg = AppSvgs.checkMark;
        break;
    }

    return Container(
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(6.r),
      ),
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            text,
            style: TextStyles.styleSubtitleMedium12(
              context,
              color: textColor,
            ),
          ),
          4.horizontalSpace,
          SvgPicture.asset(
            svg,
            width: 12.w,
            height: 12.h,
          ),
        ],
      ),
    );
  }
}
