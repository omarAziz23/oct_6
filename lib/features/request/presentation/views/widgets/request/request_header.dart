import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/core/resources/styles.dart';

class RequestHeader extends StatelessWidget {
  const RequestHeader({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            '6 أكتوبر للتنمية البشرية\nش.م.م',
            style: TextStyles.styleH1Bold16(context),
            textAlign: TextAlign.center,
          ),
        ),
        16.horizontalSpace,
        Expanded(
          child: SvgPicture.asset(
            AppSvgs.logoWithText,
          ),
        ),
      ],
    );
  }
}
