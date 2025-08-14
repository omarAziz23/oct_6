import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/helpers/extensions.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/widgets/app_cached_network_image.dart';

class BorderedImage extends StatelessWidget {
  final String image;

  const BorderedImage({super.key, required this.image});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.sizeOf(context).width,
      decoration: BoxDecoration(
        border: Border.all(
          color: context.colorScheme.brightness == Brightness.light ? AppColors.borderLight : AppColors.borderDark,
        ),
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Center(
        child: AppCachedNetworkImage(
          imgUrl: image,
          fit: BoxFit.cover,
          height: 220.h,
        ),
      ),
    );
  }
}
