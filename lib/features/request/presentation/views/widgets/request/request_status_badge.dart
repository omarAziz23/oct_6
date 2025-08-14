import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/core/resources/styles.dart';

enum RequestStatus {
  approved,
  pending,
  refused,
}

class RequestStatusBadge extends StatelessWidget {
  final RequestStatus status;

  const RequestStatusBadge({
    super.key,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    final String text;
    final Color textColor;
    final Color backgroundColor;
    final String svg;

    switch (status) {
      case RequestStatus.approved:
        text = 'تمت الموافقة';
        textColor = const Color(0xFF3C8505);
        backgroundColor = const Color(0xFFC3E6CD);
        svg = AppSvgs.checkMark;
        break;
      case RequestStatus.pending:
        text = 'قيد الانتظار';
        textColor = const Color(0xFF8F7800);
        backgroundColor = const Color(0xFFFFF5C3);
        svg = AppSvgs.clock;
        break;
      case RequestStatus.refused:
        text = 'تم الرفض';
        textColor = const Color(0xFFC60000);
        backgroundColor = const Color(0xFFFFDCE0);
        svg = AppSvgs.refused;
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
          SvgPicture.asset(
            svg,
            width: 12.w,
            height: 12.h,
          ),
          4.horizontalSpace,
          Text(
            text,
            style: TextStyles.styleSubtitleMedium12(
              context,
              color: textColor,
            ),
          ),
        ],
      ),
    );
  }
}
