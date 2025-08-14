import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:october_6/core/resources/styles.dart';

class RequestTitle extends StatelessWidget {
  const RequestTitle({
    super.key,
    required this.title,
    required this.svg,
    this.isSvgNetwork = false,
  });

  final String title;
  final String svg;
  final bool isSvgNetwork;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 16.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          isSvgNetwork
              ? SvgPicture.network(
                  svg,
                  width: 24.w,
                  height: 24.h,
                )
              : SvgPicture.asset(
                  svg,
                  width: 24.w,
                  height: 24.h,
                ),
          8.horizontalSpace,
          Text(
            title,
            style: TextStyles.styleH1Bold16(context),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
