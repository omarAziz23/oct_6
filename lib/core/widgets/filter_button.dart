import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/helpers/extensions.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/widgets/app_gradient_text.dart';

class FilterButton extends StatelessWidget {
  final String title;
  final bool isSelected;
  final VoidCallback onTap;

  const FilterButton({
    super.key,
    required this.title,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 4.w),
      child: InkWell(
        borderRadius: BorderRadius.circular(10.r),
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 8.w),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10.r),
            gradient: isSelected
                ? const LinearGradient(
                    begin: Alignment.topRight,
                    end: Alignment.bottomLeft,
                    colors: [Color(0xFF17A663), Color(0xFF006152)],
                  )
                : null,
            border: Border.all(
              color: isSelected
                  ? Colors.transparent
                  : context.colorScheme.brightness == Brightness.light
                      ? AppColors.borderLight
                      : AppColors.borderDark,
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                Icons.star,
                color:
                    isSelected ? AppColors.textDark : const Color(0xFFEDBA4A),
                size: 16.sp,
              ),
              4.horizontalSpace,
              isSelected
                  ? Text(
                      title,
                      style: TextStyles.styleH1Bold14(
                        context,
                        color: AppColors.textDark,
                      ),
                    )
                  : AppGradientText(
                      text: title,
                      style: TextStyles.styleH1Bold14(
                        context,
                      ),
                    ),
            ],
          ),
        ),
      ),
    );
  }
}
