import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';

class SuccessBody extends StatelessWidget {
  const SuccessBody({super.key, required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        decoration: BoxDecoration(
          color: DynamicColors.backgroundCard(context),
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Lottie.asset(
              AppLotties.success,
              width: 308.w,
              height: 308.h,
              repeat: false,
            ),
            Text(
              message,
              style: TextStyles.styleH1Bold24(
                context,
                color: AppColors.greenBrand,
              ),
            ),
            20.verticalSpace,
          ],
        ),
      ),
    );
  }
}
