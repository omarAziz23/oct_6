import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:october_6/core/resources/colors.dart';

class LectureMediaNavigationButton extends StatelessWidget {
  const LectureMediaNavigationButton({
    super.key,
    required this.svg,
    required this.onTap,
  });

  final String svg;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8.r),
        child: Container(
          padding: EdgeInsets.all(8.r),
          decoration: BoxDecoration(
            border: Border.all(
              color: DynamicColors.border(context),
            ),
            borderRadius: BorderRadius.circular(8.r),
          ),
          child: SvgPicture.asset(
            svg,
            colorFilter: ColorFilter.mode(
              DynamicColors.icon(context),
              BlendMode.srcIn,
            ),
          ),
        ),
      ),
    );
  }
}
