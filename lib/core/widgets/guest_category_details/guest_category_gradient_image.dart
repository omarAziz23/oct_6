import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/styles.dart';

class GuestCategoryGradientImage extends StatelessWidget {
  const GuestCategoryGradientImage({
    super.key,
    required this.title,
    required this.description,
    required this.image,
    this.imageHeight,
    required this.icon,
    required this.iconWidth,
    required this.iconHeight,
    this.iconTopPosition,
    this.iconLeftPosition,
    this.iconRightPosition,
    required this.textMaxLines,
  });

  final String title;
  final String description;
  final String image;
  final double? imageHeight;
  final String icon;
  final double iconWidth;
  final double iconHeight;
  final double? iconTopPosition;
  final double? iconLeftPosition;
  final double? iconRightPosition;
  final int textMaxLines;

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(16.r),
          child: Image.asset(
            image,
            width: double.infinity,
            height: imageHeight ?? 290.h,
            fit: BoxFit.cover,
          ),
        ),
        Positioned.fill(
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16.r),
              gradient: const LinearGradient(
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
                colors: [
                  Colors.black87,
                  Colors.transparent,
                ],
              ),
            ),
          ),
        ),
        Positioned.fill(
          child: Padding(
            padding: EdgeInsets.all(16.r),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyles.styleH1Bold16(
                    context,
                    color: Colors.white,
                  ),
                ),
                Text(
                  description,
                  style: TextStyles.styleH1Bold12(
                    context,
                    color: Colors.white,
                  ),
                  overflow: TextOverflow.ellipsis,
                  maxLines: textMaxLines,
                ),
              ],
            ),
          ),
        ),
        Positioned(
          top: iconTopPosition ?? -10.h,
          left: iconLeftPosition,
          right: iconRightPosition,
          child: Image.asset(
            icon,
            width: iconWidth,
            height: iconHeight,
          ),
        )
      ],
    );
  }
}
