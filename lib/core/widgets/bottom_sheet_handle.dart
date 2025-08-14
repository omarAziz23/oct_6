import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/colors.dart';

class BottomSheetHandle extends StatelessWidget {
  const BottomSheetHandle({
    super.key,
    this.margin,
  });

  final EdgeInsetsGeometry? margin;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: margin ?? EdgeInsets.symmetric(vertical: 16.w),
      width: 169.w,
      height: 6.h,
      decoration: BoxDecoration(
        color: DynamicColors.background(context),
        borderRadius: BorderRadius.circular(10.r),
      ),
    );
  }
}
