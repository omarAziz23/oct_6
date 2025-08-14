import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:october_6/core/resources/colors.dart';

class OnboardingNavButton extends StatelessWidget {
  const OnboardingNavButton({
    super.key,
    required this.onTap,
    required this.icon,
    this.isDisabled = false,
  });

  final VoidCallback onTap;
  final String icon;
  final bool isDisabled;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12.r),
        child: Opacity(
          opacity: isDisabled ? 0.5 : 1,
          child: Container(
            width: 64.w,
            height: 64.h,
            padding: EdgeInsets.symmetric(
              horizontal: 20.w,
              vertical: 20.h,
            ),
            decoration: BoxDecoration(
              color: AppColors.cardBackground,
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(
                color: Colors.transparent,
                width: 1.0,
              ),
            ),
            child: SvgPicture.asset(
              icon,
            ),
          ),
        ),
      ),
    );
  }
}
