import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gradient_borders/box_borders/gradient_box_border.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';

class OctoberMediaItem extends StatelessWidget {
  const OctoberMediaItem({
    super.key,
    required this.onPressed,
    required this.title,
    required this.image,
  });

  final VoidCallback onPressed;
  final String title;
  final String image;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      child: Container(
        decoration: BoxDecoration(
          color: DynamicColors.backgroundCard(context),
          borderRadius: BorderRadius.circular(16.r),
          border: const GradientBoxBorder(
            gradient: AppColors.appGradient,
          ),
        ),
        child: Row(
          children: [
            Image.asset(
              image,
            ),
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: 16.w,
                  vertical: 16.h,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      title,
                      style: TextStyles.styleH1Bold16(context),
                    ),
                    Icon(
                      Icons.arrow_forward_ios,
                      size: 20.sp,
                      color: DynamicColors.icon(context),
                    ),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
