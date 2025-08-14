import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gradient_borders/gradient_borders.dart';
import 'package:october_6/core/resources/colors.dart';

class SelectableCircle extends StatelessWidget {
  const SelectableCircle({super.key, required this.isSelected});

  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 16.w,
      height: 16.h,
      decoration: BoxDecoration(
        border: isSelected
            ? const GradientBoxBorder(
                gradient: AppColors.appGradient,
              )
            : Border.all(
                color: DynamicColors.borderDarkGrey(context),
              ),
        shape: BoxShape.circle,
      ),
      child: isSelected
          ? Container(
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                border: GradientBoxBorder(
                  gradient: AppColors.appGradient,
                  width: 3.5,
                ),
              ),
            )
          : const SizedBox.shrink(),
    );
  }
}
