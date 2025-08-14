import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';

class AppTextField extends StatefulWidget {
  const AppTextField({
    super.key,
    required this.hint,
    required this.prefixIcon,
    this.isPassword = false,
    this.validator,
    this.controller, this.autoValidateMode,
  });

  final String hint;
  final String prefixIcon;
  final bool isPassword;
  final String? Function(String?)? validator;
  final TextEditingController? controller;
  final AutovalidateMode? autoValidateMode;

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  late bool _isObscured;

  @override
  void initState() {
    super.initState();
    _isObscured = widget.isPassword;
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      cursorColor: AppColors.lightBackground,
      autovalidateMode: widget.autoValidateMode,
      cursorWidth: 1.5.w,
      cursorHeight: 20.h,
      obscureText: _isObscured,
      style: TextStyles.styleH1Bold16(context, color: AppColors.textWhite),
      decoration: InputDecoration(
        isDense: false,
        hintText: widget.hint,
        filled: true,
        fillColor: AppColors.lightBackground.withValues(alpha: 0.1),
        prefixIcon: Padding(
          padding: EdgeInsets.all(14.w),
          child: SvgPicture.asset(
            widget.prefixIcon,
            width: 10.w,
            height: 10.h,
          ),
        ),
        suffixIcon: widget.isPassword
            ? IconButton(
                icon: SvgPicture.asset(
                  AppSvgs.eyeSlash,
                  height: 20.h,
                ),
                onPressed: () {
                  setState(() {
                    _isObscured = !_isObscured;
                  });
                },
              )
            : null,
        hintStyle: TextStyles.styleParagraphRegular14(context,
            color: AppColors.textGreyed),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.r),
          borderSide: BorderSide(
            color: AppColors.lightBackground.withValues(alpha: 0.1),
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.r),
          borderSide: BorderSide(
            color: AppColors.lightBackground.withValues(alpha: 0.1),
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.r),
          borderSide: BorderSide(
            color: AppColors.lightBackground.withValues(alpha: 0.1),
          ),
        ),
      ),
      validator: widget.validator,
    );
  }
}
