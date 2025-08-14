import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gradient_borders/gradient_borders.dart';
import 'package:october_6/core/helpers/extensions.dart';
import 'package:october_6/core/models/arguments_models/filter_args.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/routing/routes.dart';
import 'package:october_6/core/widgets/app_button.dart';
import 'package:october_6/core/widgets/app_gradient_text.dart';
import 'package:october_6/features/store/presentation/manager/cart_cubit/cart_cubit.dart';

class RegisterAndFilter extends StatelessWidget {
  const RegisterAndFilter({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.r),
      width: double.infinity,
      decoration: BoxDecoration(
        color: DynamicColors.backgroundCard(context),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: 16.h,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 8.h,
                  children: [
                    AppGradientText(
                      text: 'اكتشف إمكانياتك',
                      style: TextStyles.styleSubtitleMedium14(context),
                    ),
                    Text(
                      'مستقبلك يبدأ مع مراكز 6 اكتوبر : دورات تُغير مسارك المهني',
                      style: TextStyles.styleH1Bold16(context),
                    ),
                  ],
                ),
              ),
              ClipRRect(
                borderRadius: BorderRadius.circular(16.r),
                child: Image.asset(
                  AppGif.filter,
                  width: 60.w,
                  height: 60.h,
                ),
              ),
            ],
          ),
          IntrinsicHeight(
            child: Row(
              spacing: 16.w,
              children: [
                Expanded(
                  child: AppButton(
                    onTap: () {},
                    title: 'سجل الان',
                  ),
                ),
                Expanded(
                  child: AppButton(
                    onTap: () {
                      context.pushNamed(
                        Routes.filter,
                        arguments: FilterArgs(
                          cartCubit: context.read<CartCubit>(),
                        ),
                      );
                    },
                    titleWidget: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SvgPicture.asset(
                          AppSvgs.filterSquare,
                          width: 24.w,
                          height: 24.h,
                        ),
                        8.horizontalSpace,
                        AppGradientText(
                          text: 'فلترة النتائج',
                          style: TextStyles.styleH1Bold16(context),
                        ),
                      ],
                    ),
                    isFilled: false,
                    border: const GradientBoxBorder(
                      gradient: AppColors.appGradient,
                    ),
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
