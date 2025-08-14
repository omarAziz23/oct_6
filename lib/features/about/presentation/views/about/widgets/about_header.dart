import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:october_6/core/resources/assets.dart';

class AboutHeader extends StatelessWidget {
  const AboutHeader({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      clipBehavior: Clip.none,
      children: [
        SvgPicture.asset(AppSvgs.brand),
        Image.asset(AppImages.imagesGroup),
        Positioned(
          right: 8.w,
          bottom: -20.h,
          child: SvgPicture.asset(
            AppSvgs.logoWithText,
            width: 164.w,
          ),
        ),
      ],
    );
  }
}
