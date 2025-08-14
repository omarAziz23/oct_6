import 'package:flutter/material.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:shimmer/shimmer.dart';

class AppShimmer extends StatelessWidget {
  const AppShimmer({
    super.key,
    this.width,
    this.height,
    this.borderRadius,
    this.baseColor,
    this.highlightColor,
    this.isOnSurface = false,
  });

  final double? width;
  final double? height;
  final BorderRadiusGeometry? borderRadius;
  final Color? baseColor;
  final Color? highlightColor;
  final bool isOnSurface;

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: baseColor ?? (isOnSurface
          ? DynamicColors.border(context)
          : DynamicColors.background(context)),
      highlightColor: highlightColor ?? (isOnSurface
          ? DynamicColors.background(context)
          : DynamicColors.border(context)),
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          borderRadius: borderRadius,
          color: Colors.white,
        ),
      ),
    );
  }
}
