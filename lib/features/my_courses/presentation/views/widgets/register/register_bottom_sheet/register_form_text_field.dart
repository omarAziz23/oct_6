import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';

class RegisterFormTextField extends StatelessWidget {
  const RegisterFormTextField({
    super.key,
    required this.title,
    required this.hintText,
    this.keyboardType,
    this.validator,
    required this.controller,
  });

  final String title;
  final String hintText;
  final TextInputType? keyboardType;
  final String? Function(String?)? validator;
  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyles.styleSubtitleMedium14(context),
        ),
        6.verticalSpace,
        TextFormField(
          controller: controller,
          style: TextStyles.styleParagraphRegular14(
            context,
            color: DynamicColors.textColor(context),
          ),
          keyboardType: keyboardType,
          cursorHeight: 20.h,
          validator: validator,
          cursorColor: AppColors.greenBrand,
          decoration: InputDecoration(
            isDense: true,
            hintText: hintText,
            hintStyle: TextStyles.styleParagraphRegular14(
              context,
              color: AppColors.disabled,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(4.r),
              borderSide: BorderSide(color: DynamicColors.formBorder(context)),
            ),
            contentPadding: EdgeInsets.all(12.r),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(4.r),
              borderSide: BorderSide(color: DynamicColors.formBorder(context)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(4.r),
              borderSide: const BorderSide(
                color: AppColors.greenBrand,
              ),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(4.r),
              borderSide: const BorderSide(
                color: AppColors.textError,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
