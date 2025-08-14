import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';

class AppTitleText extends StatelessWidget {
  const AppTitleText({
    super.key,
    required this.title,
    required this.subtitle,
  });

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyles.styleH1Bold16(
            context,
          ),
        ),
        2.verticalSpace,
        Text(
          subtitle,
          style: TextStyles.styleSubtitleMedium14(
            context,
            color: AppColors.greenBrand,
          ),
        ),
      ],
    );
  }
}
