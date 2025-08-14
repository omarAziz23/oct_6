import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';

class ActiveFilterSectionItem extends StatelessWidget {
  const ActiveFilterSectionItem({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(8.r),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.r),
        gradient: AppColors.appGradient,
      ),
      child: Row(
        spacing: 8.w,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            title,
            style: TextStyles.styleParagraphRegular16(
              context,
              color: AppColors.textDark,
            ),
          ),
          SvgPicture.asset(
            AppSvgs.tickSquare,
            height: 24.h,
            width: 24.w,
          ),
        ],
      ),
    );
  }
}
