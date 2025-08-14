import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';

class AddNewPaymentMethods extends StatelessWidget {
  const AddNewPaymentMethods({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'طرق الدفع',
          style: TextStyles.styleH1Bold16(context),
        ),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 5.h),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(4.r),
            gradient: AppColors.appGradient,
          ),
          child: Row(
            spacing: 8.w,
            children: [
              Text(
                'اضافة طرق دفع جديدة',
                style: TextStyles.styleH1Bold14(context, color: AppColors.textDark),
              ),
              Icon(
                Icons.add_rounded,
                size: 24.w,
                color: AppColors.textDark,
              )
            ],
          ),
        ),
      ],
    );
  }
}
