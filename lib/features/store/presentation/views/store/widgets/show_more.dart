import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/widgets/app_gradient_text.dart';

class ShowMore extends StatelessWidget {
  const ShowMore({
    super.key,
    required this.title,
    this.showMoreText,
    this.onTap,
  });

  final String title;
  final String? showMoreText;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyles.styleH1Bold16(context),
        ),
        GestureDetector(
          onTap: onTap,
          child: Row(
            children: [
              AppGradientText(
                text: showMoreText ?? 'عرض المزيد',
                style: TextStyles.styleH1Bold14(context),
              ),
              6.horizontalSpace,
              SvgPicture.asset(
                AppSvgs.arrowLeft,
                height: 18.h,
                width: 18.w,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
