import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gradient_borders/box_borders/gradient_box_border.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';

class AnswerOption extends StatelessWidget {
  final String text;
  final bool isSelected;
  final VoidCallback onTap;

  const AnswerOption({
    super.key,
    required this.text,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8.r),
        child: Padding(
          padding: EdgeInsets.all(8.r),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 16.w,
                height: 16.h,
                decoration: BoxDecoration(
                  border: isSelected
                      ? const GradientBoxBorder(gradient: AppColors.appGradient)
                      : Border.all(
                          color: DynamicColors.borderDarkGrey(context),
                        ),
                  shape: BoxShape.circle,
                ),
                child: isSelected
                    ? Container(
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          border: GradientBoxBorder(
                            gradient: AppColors.appGradient,
                            width: 3.5,
                          ),
                        ),
                      )
                    : const SizedBox.shrink(),
              ),
              8.horizontalSpace,
              Text(
                text,
                style: TextStyles.styleH1Bold14(
                  context,
                  color: DynamicColors.textParagraph(context),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
