import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gradient_borders/box_borders/gradient_box_border.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';

class SemesterContainer extends StatelessWidget {
  const SemesterContainer({
    super.key, required this.svg, required this.title, required this.onTap,
  });
  final String svg;
  final String title;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(
          vertical: 10.h,
        ),
        decoration: BoxDecoration(
          border: const GradientBoxBorder(gradient: AppColors.appGradient),
          borderRadius: BorderRadius.circular(
            12.r,
          ),
        ),
        child: Column(
          children: [
            SvgPicture.asset(
              svg,
            ),
            6.verticalSpace,
            Text(
              title,
              style: TextStyles.styleSubtitleMedium12(context),
            )
          ],
        ),
      ),
    );
  }
}
