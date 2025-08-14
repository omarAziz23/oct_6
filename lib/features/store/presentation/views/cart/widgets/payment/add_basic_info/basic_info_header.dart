import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/core/resources/styles.dart';

class BasicInfoHeader extends StatelessWidget {
  const BasicInfoHeader({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 2.h,
          children: [
            Text(
              'البيانات الاساسية',
              style: TextStyles.styleH1Bold16(context),
            ),
            Text(
              'يرجى ادخال البيانات التالية',
              style: TextStyles.styleParagraphRegular14(context),
            ),
          ],
        ),
        Image.asset(
          AppGif.user,
          width: 52.w,
          height: 52.h,
        ),
      ],
    );
  }
}
