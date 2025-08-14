import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gradient_borders/box_borders/gradient_box_border.dart';
import 'package:october_6/core/helpers/extensions.dart';
import 'package:october_6/core/helpers/helper_methods.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/routing/routes.dart';
import 'package:october_6/core/shared/shared_pref_helper.dart';
import 'package:october_6/core/shared/shared_pref_keys.dart';
import 'package:october_6/core/widgets/app_button.dart';
import 'package:october_6/core/widgets/app_gradient_text.dart';

class AfterSplashBody extends StatelessWidget {
  const AfterSplashBody({super.key});

  @override
  Widget build(BuildContext context) {
    final String token = SharedPrefHelper.getString(key: SharedPrefKeys.token);
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 40.h),
      child: Column(
        spacing: 8.h,
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20.r),
              border: const GradientBoxBorder(gradient: AppColors.appGradient),
            ),
            child: Text(
              'مراكز 6 اكتوبر',
              style: TextStyles.styleH1Bold16(context),
            ),
          ),
          Text(
            'التعليم بسهولة مع مراكز 6 أكتوبر',
            style: TextStyles.styleH1Bold25(context),
          ),
          Text(
            'دروس اونلاين و اوفلاين لكل مرحلة تعليمية',
            style: TextStyles.styleParagraphRegular16(
              context,
              color: DynamicColors.textParagraph(context),
            ),
          ),
          Padding(
            padding: EdgeInsets.only(top: 24.h),
            child: Row(
              spacing: 8.h,
              children: [
                Expanded(
                  child: AppButton(
                    onTap: () => onTap(context, token),
                    title: 'تواصل معنا',
                  ),
                ),
                Expanded(
                  child: GestureDetector(
                    onTap: () => onTap(context, token),
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 23.5.w, vertical: 20.h),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16.r),
                        border: const GradientBoxBorder(gradient: AppColors.appGradient),
                      ),
                      child: Center(
                        child: AppGradientText(
                          text: 'من نحن',
                          style: TextStyles.styleH1Bold16(context),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void onTap(BuildContext context, String token) {
    SharedPrefHelper.getBool(key: SharedPrefKeys.firstLaunch)
        ? isTokenExpired(token)
            ? context.pushNamedAndRemoveUntil(
                Routes.login,
                predicate: (route) => false,
              )
            : context.pushNamedAndRemoveUntil(
                Routes.navigationBar,
                predicate: (route) => false,
              )
        : context.pushNamedAndRemoveUntil(
            Routes.onboarding,
            predicate: (route) => false,
          );
  }
}
