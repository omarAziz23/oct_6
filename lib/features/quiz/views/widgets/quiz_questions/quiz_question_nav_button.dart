import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:october_6/core/resources/colors.dart';

class QuizQuestionPaginationButton extends StatelessWidget {
  const QuizQuestionPaginationButton({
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
    return GestureDetector(
      onTap: onTap,
      child: Opacity(
        opacity: isDisabled ? 0.5 : 1,
        child: Container(
          width: 64.w,
          height: 64.h,
          padding: EdgeInsets.symmetric(
            horizontal: 16.w,
            vertical: 16.h,
          ),
          decoration: BoxDecoration(
            color: AppColors.cardBackground,
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(
              color: AppColors.greenBrand,
              width: 1.0,
            ),
          ),
          child: SizedBox(
            child: SvgPicture.asset(
              icon,
            ),
          ),
        ),
      ),
    );
  }
}
