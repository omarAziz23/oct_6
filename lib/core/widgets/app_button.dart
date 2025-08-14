import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';

class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.onTap,
    this.isFilled = true,
    this.title,
    this.textColor,
    this.borderColor,
    this.borderRadius,
    this.titleWidget,
    this.height,
    this.width,
    this.isWrapContent = false,
    this.border,
    this.isLoading,
    this.padding,
  });

  final String? title;
  final VoidCallback? onTap;
  final bool isFilled;
  final Color? textColor;
  final Color? borderColor;
  final BorderRadiusGeometry? borderRadius;
  final Widget? titleWidget;
  final double? height;
  final double? width;
  final bool isWrapContent;
  final BoxBorder? border;
  final bool? isLoading;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    final bool loading = isLoading ?? false;

    // Choose the inner content: show CircularProgressIndicator if loading.
    final Widget content = loading
        ? SizedBox(
            height: 24.h,
            width: 24.h,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              valueColor: AlwaysStoppedAnimation<Color>(
                textColor ?? AppColors.textWhite,
              ),
            ),
          )
        : titleWidget ??
            Text(
              title ?? '',
              style: TextStyles.styleH1Bold16(
                context,
                color: textColor ?? AppColors.textWhite,
              ),
            );

    // Configure the TextButton style.
    final ButtonStyle textButtonStyle = TextButton.styleFrom(
      padding: padding ??
          EdgeInsets.symmetric(
            horizontal: isFilled ? 23.5.w : 22.5.w,
            vertical: isFilled ? 20.h : 19.h,
          ),
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: borderRadius ?? BorderRadius.circular(16.r),
        side: isFilled
            ? BorderSide.none
            : (border == null
                ? BorderSide(
                    color: textColor ?? AppColors.borderLight,
                  )
                : BorderSide.none),
      ),
      backgroundColor: !isFilled ? Colors.transparent : null,
    );

    // Build the TextButton.
    Widget button = TextButton(
      onPressed: loading ? null : onTap, // Disable tap when loading
      style: textButtonStyle,
      child: isWrapContent ? content : Center(child: content),
    );

    if (isFilled) {
      // Filled button: Wrap with a Container that applies the gradient and optional border.
      button = Container(
        height: isWrapContent ? null : height,
        width: isWrapContent ? null : width,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topRight,
            end: Alignment.bottomLeft,
            colors: [
              Color(0xFF17A663),
              Color(0xFF006152),
            ],
          ),
          borderRadius: borderRadius ?? BorderRadius.circular(16.r),
          border: border,
        ),
        child: button,
      );
    } else {
      // Non-filled button: If a custom BoxBorder is provided, wrap the button in a Container to apply it.
      if (border != null) {
        button = Container(
          decoration: BoxDecoration(
            border: border,
            borderRadius: borderRadius ?? BorderRadius.circular(16.r),
          ),
          child: button,
        );
      }
      // If not wrapping content, enforce height and width.
      if (!isWrapContent) {
        button = SizedBox(
          height: height,
          width: width,
          child: button,
        );
      }
    }

    // If loading, apply opacity to indicate disabled state.
    return Opacity(
      opacity: loading ? 0.8 : 1.0,
      child: button,
    );
  }
}
