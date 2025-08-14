import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:october_6/core/resources/colors.dart';

class SocialItem extends StatelessWidget {
  const SocialItem({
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
        child: Padding(
          padding: EdgeInsets.all(4.r),
          child: SvgPicture.asset(
            svg,
            width: 24.w,
            height: 24.h,
            colorFilter: ColorFilter.mode(
              DynamicColors.backgroundCard(context),
              BlendMode.srcIn,
            ),
          ),
        ),
      ),
    );
  }
}
