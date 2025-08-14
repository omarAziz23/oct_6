import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';

class ChangePasswordTextField extends StatefulWidget {
  const ChangePasswordTextField({
    super.key,
    required this.title,
    required this.hint,
    this.validator,
    this.controller,
  });

  final String title;
  final String hint;
  final String? Function(String?)? validator;
  final TextEditingController? controller;

  @override
  State<ChangePasswordTextField> createState() => _ChangePasswordTextFieldState();
}

class _ChangePasswordTextFieldState extends State<ChangePasswordTextField> {
  bool _isObscured = true;

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 6.h,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.title,
          style: TextStyles.styleSubtitleMedium14(context),
        ),
        TextFormField(
          controller: widget.controller,
          cursorColor: AppColors.greenBrand,
          autovalidateMode: AutovalidateMode.onUnfocus,
          cursorWidth: 2.w,
          cursorHeight: 20.h,
          obscureText: _isObscured,
          style: TextStyles.styleH1Bold16(context, color: AppColors.textGreyed),
          decoration: InputDecoration(
            isDense: true,
            hintText: widget.hint,
            filled: true,
            fillColor: DynamicColors.backgroundCard(context),
            prefixIcon: Padding(
              padding: EdgeInsets.all(14.w),
              child: SvgPicture.asset(
                AppSvgs.key,
                colorFilter: const ColorFilter.mode(
                  AppColors.disabled,
                  BlendMode.srcIn,
                ),
              ),
            ),
            suffixIcon: IconButton(
              icon: SvgPicture.asset(
                AppSvgs.eyeSlash,
                height: 20.h,
                colorFilter: const ColorFilter.mode(
                  AppColors.disabled,
                  BlendMode.srcIn,
                ),
              ),
              onPressed: () {
                setState(() {
                  _isObscured = !_isObscured;
                });
              },
            ),
            hintStyle: TextStyles.styleParagraphRegular14(
              context,
              color: AppColors.textGreyed,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.r),
              borderSide: BorderSide(
                color: DynamicColors.borderDarkGrey(context),
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.r),
              borderSide: BorderSide(
                color: DynamicColors.borderDarkGrey(context),
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.r),
              borderSide: BorderSide(
                color: DynamicColors.borderDarkGrey(context),
              ),
            ),
          ),
          validator: widget.validator,
        ),
      ],
    );
  }
}
