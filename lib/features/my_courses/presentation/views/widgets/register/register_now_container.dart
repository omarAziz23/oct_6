import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:october_6/core/helpers/extensions.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/features/my_courses/presentation/views/widgets/register/register_now_button.dart';

class RegisterNowContainer extends StatelessWidget {
  const RegisterNowContainer({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        width: double.infinity,
        margin: EdgeInsets.symmetric(
          horizontal: 16.w,
          vertical: 16.h,
        ),
        decoration: BoxDecoration(
          color: context.colorScheme.primary,
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: Column(
          children: [
            16.verticalSpace,
            SvgPicture.asset(
              AppSvgs.logoWithText,
              width: 147.w,
            ),
            16.verticalSpace,
            Expanded(
              child: Image.asset(
                AppGif.email,
                fit: BoxFit.contain,
              ),
            ),
            16.verticalSpace,
            Text(
              'سجل فى مراكز 6 أكتوبر',
              style: TextStyles.styleH1Bold14(context),
            ),
            Text(
              'رقم 1 فى التدريب المهنى',
              style: TextStyles.styleSubtitleMedium14(
                context,
                color: AppColors.greenBrand,
              ),
            ),
            16.verticalSpace,
            const RegisterNowButton(
              isWrapContent: true,
            ),
            16.verticalSpace,
          ],
        ),
      ),
    );
  }
}
