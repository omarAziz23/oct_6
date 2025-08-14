import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/helpers/extensions.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';

class RegisterBottomSheetHeader extends StatelessWidget {
  const RegisterBottomSheetHeader({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              GestureDetector(
                onTap: () => context.pop(),
                child: Icon(
                  Icons.arrow_back,
                  color: context.colorScheme.onPrimary,
                  size: 20.sp,
                ),
              ),
              8.horizontalSpace,
              Text(
                'سجل فى مراكز 6 أكتوبر',
                style: TextStyles.styleH1Bold14(context),
              ),
            ],
          ),
          8.verticalSpace,
          Text(
            'رقم 1 فى التدريب المهنى',
            style: TextStyles.styleSubtitleMedium14(
              context,
              color: AppColors.greenBrand,
            ),
            textAlign: TextAlign.start,
          ),
        ],
      ),
    );
  }
}
