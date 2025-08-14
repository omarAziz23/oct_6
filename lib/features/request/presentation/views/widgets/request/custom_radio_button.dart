import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gradient_borders/box_borders/gradient_box_border.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';

class CustomRadioButton extends StatelessWidget {
  const CustomRadioButton({
    super.key,
    required this.onTap,
    required this.title,
    required this.isSelected,
  });

  final VoidCallback onTap;
  final String title;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8.r),
      child: Padding(
        padding: EdgeInsets.all(4.r),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 16.w,
              height: 16.h,
              decoration: BoxDecoration(
                border: isSelected
                    ? const GradientBoxBorder(
                        gradient: AppColors.appGradient,
                      )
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
              title,
              style: TextStyles.styleH1Bold16(
                context,
                color: DynamicColors.textParagraph(context),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
