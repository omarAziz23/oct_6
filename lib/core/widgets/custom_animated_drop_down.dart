import 'package:animated_custom_dropdown/custom_dropdown.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';

class CustomAnimatedDropDown<T> extends StatelessWidget {
  const CustomAnimatedDropDown({
    super.key,
    this.title,
    required this.hintText,
    required this.items,
    this.onChanged,
  });

  final String? title;
  final String hintText;
  final List<T> items;
  final dynamic Function(T?)? onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (title != null)
          Text(
            title ?? '',
            style: TextStyles.styleSubtitleMedium14(context),
          ),
        if (title != null) 6.verticalSpace,
        CustomDropdown<T>(
          hintText: hintText,
          items: items,
          decoration: customDropdownDecoration(context),
          closedHeaderPadding: EdgeInsets.all(12.r),
          onChanged: onChanged,
          validator: (value) {
            if (value == null) {
              return ' برجاء اختيار $title.';
            }
            return null;
          },
        ),
      ],
    );
  }

  CustomDropdownDecoration customDropdownDecoration(BuildContext context) {
    return CustomDropdownDecoration(
      hintStyle: TextStyles.styleParagraphRegular14(
        context,
        color: AppColors.disabled,
      ),
      headerStyle: TextStyles.styleParagraphRegular14(
        context,
        color: DynamicColors.textColor(context),
      ),
      listItemStyle: TextStyles.styleParagraphRegular14(
        context,
        color: AppColors.disabled,
      ),
      errorStyle: TextStyles.styleParagraphRegular14(
        context,
        color: AppColors.textError,
      ),
      closedBorder: Border.all(
        color: DynamicColors.formBorder(context),
      ),
      closedBorderRadius: BorderRadius.circular(4.r),
      closedErrorBorder: Border.all(
        color: AppColors.textError,
      ),
      closedErrorBorderRadius: BorderRadius.circular(4.r),
      expandedBorder: Border.all(
        color: DynamicColors.formBorder(context),
      ),
      closedFillColor: DynamicColors.backgroundCard(context),
      expandedFillColor: DynamicColors.backgroundCard(context),
      expandedBorderRadius: BorderRadius.circular(4.r),
    );
  }
}
