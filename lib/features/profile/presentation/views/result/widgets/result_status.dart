import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/features/profile/data/models/result_model/result_response.dart';

class ResultStatus extends StatelessWidget {
  const ResultStatus({
    super.key,
    required this.subject,
  });

  final Subject subject;

  Color get bgColorFromNetwork {
    final hex = subject.color.replaceAll('#', '');
    final argbHex = 'FF$hex';
    return Color(int.parse(argbHex, radix: 16));
  }

  @override
  Widget build(BuildContext context) {
    Color bgColor;
    switch (subject.degree) {
      case 'ممتاز':
        bgColor = const Color(0xFF0093C9);
        break;
      case 'جيد جدا':
        bgColor = const Color(0xFF008B35);
        break;
      case 'مقبول':
        bgColor = const Color(0xFFE9D347);
        break;
      case 'ضعيف':
        bgColor = const Color(0xFFCE0000);
        break;
      case 'ضعيف جدا':
        bgColor = const Color(0xFF718093);
        break;
      default:
        bgColor = const Color(0xFF0093C9);
    }
    return Container(
      width: 78.w,
      padding: EdgeInsets.symmetric(vertical: 8.h),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Center(
        child: Text(
          subject.degree,
          style: TextStyles.styleSubtitleMedium14(context, color: Colors.white),
          textDirection: TextDirection.rtl,
        ),
      ),
    );
  }
}
