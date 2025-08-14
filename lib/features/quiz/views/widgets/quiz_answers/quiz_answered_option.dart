import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gradient_borders/box_borders/gradient_box_border.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';

class QuizAnsweredOption extends StatelessWidget {
  final String answer;
  /// Indicates whether the user selected this option.
  final bool isUserSelected;
  /// Indicates whether this option is the correct one.
  final bool isCorrectOption;

  const QuizAnsweredOption({
    super.key,
    required this.answer,
    required this.isUserSelected,
    required this.isCorrectOption,
  });

  @override
  Widget build(BuildContext context) {
    // Determine text color:
    // - If the option is correct, display green.
    // - If the user selected this option but it's wrong, display red.
    // - Otherwise, use the default text color.
    final Color textColor = isCorrectOption
        ? AppColors.greenBrand
        : (isUserSelected
        ? const Color(0xFFC34E4E)
        : DynamicColors.textParagraph(context));

    // Determine which icon to show:
    // - If the option is correct (even if not selected), show the correct icon.
    // - Otherwise, if the user selected it and it's not correct, show the wrong icon.
    Widget? indicator;
    if (isCorrectOption) {
      indicator = SvgPicture.asset(
        AppSvgs.correct,
        width: 14.w,
        height: 14.h,
      );
    } else if (isUserSelected && !isCorrectOption) {
      indicator = SvgPicture.asset(
        AppSvgs.wrong,
        width: 14.w,
        height: 14.h,
      );
    }

    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.h),
      child: Row(
        children: [
          Container(
            width: 16.w,
            height: 16.h,
            decoration: BoxDecoration(
              border: isUserSelected
                  ? const GradientBoxBorder(gradient: AppColors.appGradient)
                  : Border.all(
                color: DynamicColors.borderDarkGrey(context),
              ),
              shape: BoxShape.circle,
            ),
            child: isUserSelected
                ? Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: GradientBoxBorder(
                  gradient: AppColors.appGradient,
                  width: 3.5.w,
                ),
              ),
            )
                : const SizedBox.shrink(),
          ),
          10.horizontalSpace,
          Text(
            answer,
            style: TextStyles.styleH1Bold14(context, color: textColor),
          ),
          10.horizontalSpace,
          if (indicator != null) indicator,
        ],
      ),
    );
  }
}
