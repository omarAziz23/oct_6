import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/core/resources/styles.dart';

class ProductToolsItem extends StatelessWidget {
  const ProductToolsItem({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 16.w,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Image.asset(
          AppImages.photoshop,
          width: 40.w,
          height: 40.h,
        ),
        Text(
          'Photoshop',
          style: TextStyles.styleH1Bold16(context),
        ),
      ],
    );
  }
}
