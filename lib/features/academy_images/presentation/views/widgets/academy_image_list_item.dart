import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/widgets/app_cached_network_image.dart';

class AcademyImageListItem extends StatelessWidget {
  const AcademyImageListItem({
    super.key,
    required this.isSelected,
    required this.image,
  });

  final bool isSelected;
  final String image;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(
          color: isSelected ? AppColors.borderLight : Colors.transparent,
          width: 1,
        ),
        borderRadius: BorderRadius.circular(2.r),
      ),
      padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 2.h),
      child: Opacity(
        opacity: isSelected ? 1 : 0.75,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(2.r),
          child: AppCachedNetworkImage(
            imgUrl: image,
            width: 60.w,
            height: 60.h,
          ),
        ),
      ),
    );
  }
}
