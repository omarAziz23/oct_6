import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/core/resources/styles.dart';

class NoResult extends StatelessWidget {
  const NoResult({
    super.key,
    required this.title,
    this.svg,
  });

  final String title;
  final String? svg;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SvgPicture.asset(
          svg ?? AppSvgs.noResult,
          width: 216.w,
          height: 100.h,
        ),
        16.verticalSpace,
        Text(
          title,
          style: TextStyles.styleH1Bold16(context),
        ),
      ],
    );
  }
}
