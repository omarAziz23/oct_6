import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/colors.dart';

class AppCachedNetworkImage extends StatelessWidget {
  const AppCachedNetworkImage({
    super.key,
    required this.imgUrl,
    this.height,
    this.width,
    this.borderRadiusValue,
    this.boxColor,
    this.icon,
    this.fit,
    this.fullImgUrl,
    this.borderRadius,
    this.filterQuality,
  });

  final String imgUrl;
  final String? fullImgUrl;
  final double? height;
  final double? width;
  final double? borderRadiusValue;
  final BorderRadiusGeometry? borderRadius;
  final Color? boxColor;
  final IconData? icon;
  final BoxFit? fit;
  final FilterQuality? filterQuality;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: borderRadius ?? BorderRadius.circular(borderRadiusValue ?? 0),
      child: CachedNetworkImage(
        imageUrl: fullImgUrl ?? 'https://elearningapi.trscorg.com/AppMedia/$imgUrl',
        width: width,
        height: height,
        fit: fit ?? BoxFit.cover,
        filterQuality: filterQuality ?? FilterQuality.low,
        placeholder: (context, url) => const Center(
          child: CircularProgressIndicator(
            color: AppColors.greenBrand,
          ),
        ),
        errorWidget: (context, url, error) {
          return Center(
            child: Container(
              decoration: BoxDecoration(
                color: boxColor ?? DynamicColors.backgroundCard(context),
              ),
              child: Icon(
                icon ?? Icons.error,
                color: AppColors.greenBrand,
                size: 45.w,
              ),
            ),
          );
        },
      ),
    );
  }
}
