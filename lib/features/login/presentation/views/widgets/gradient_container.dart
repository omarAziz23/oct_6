import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:october_6/core/resources/assets.dart';

import 'gradient_container_content.dart';

class GradientContainer extends StatelessWidget {
  const GradientContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.sizeOf(context).width,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [
            Color(0xFF243427),
            Color(0xFF261F30),
            Color(0xFF1D2736),
          ],
        ),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(30.r),
          topRight: Radius.circular(30.r),
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            bottom: 0,
            child: SvgPicture.asset(
              AppSvgs.texture2,
              colorFilter: const ColorFilter.mode(
                Color(0xFF27294f),
                BlendMode.srcIn,
              ),
            ),
          ),
          const GradientContainerContent(),
        ],
      ),
    );
  }
}
