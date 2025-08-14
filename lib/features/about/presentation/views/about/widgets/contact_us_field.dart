import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:october_6/core/helpers/extensions.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';

class ContactUsField extends StatelessWidget {
  const ContactUsField({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'البريد الالكترونى',
          style: TextStyles.styleSubtitleMedium14(context),
        ),
        6.verticalSpace,
        SizedBox(
          height: 46.h,
          child: TextFormField(
            style: TextStyles.styleParagraphRegular14(
              context,
              color: context.colorScheme.secondary,
            ),
            cursorHeight: 20.h,
            cursorColor: AppColors.greenBrand,
            decoration: InputDecoration(
              isDense: true,
              hintText: 'ادخل بريدك الالكتروني',
              hintStyle: TextStyles.styleParagraphRegular14(
                context,
                color: AppColors.disabled,
              ),
              suffixIcon: IconButton(
                icon: SvgPicture.asset(
                  AppSvgs.send,
                  colorFilter: ColorFilter.mode(
                    context.colorScheme.onPrimary,
                    BlendMode.srcIn,
                  ),
                ),
                onPressed: () {},
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(4.r),
                borderSide: BorderSide(
                  color: context.colorScheme.brightness == Brightness.dark
                      ? AppColors.borderGreyDark
                      : AppColors.borderLight,
                ),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(4.r),
                borderSide: BorderSide(
                  color: context.colorScheme.brightness == Brightness.dark
                      ? AppColors.borderGreyDark
                      : AppColors.borderLight,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(4.r),
                borderSide: const BorderSide(
                  color: AppColors.greenBrand,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
