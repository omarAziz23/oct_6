import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/widgets/app_button.dart';

class RequestButton extends StatelessWidget {
  const RequestButton({
    super.key,
    required this.onTap,
    required this.title,
    required this.svg, required this.isLoading,
  });

  final VoidCallback? onTap;
  final String title;
  final String svg;
  final bool isLoading;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 26.h),
      child: AppButton(
        onTap: onTap,
        isLoading: isLoading,
        titleWidget: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              title,
              style: TextStyles.styleH1Bold16(
                context,
                color: AppColors.textWhite,
              ),
            ),
            8.horizontalSpace,
            SvgPicture.asset(
              svg,
              width: 24.w,
              height: 24.h,
            ),
          ],
        ),
      ),
    );
  }
}
