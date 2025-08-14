import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/core/resources/styles.dart';

class AcademyBranchesHeader extends StatelessWidget {
  const AcademyBranchesHeader({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'أفرع المؤسسة',
              style: TextStyles.styleH1Bold24(context),
            ),
            Text(
              'تواصل مع افرع مراكز ٦ اكتوبر',
              style: TextStyles.styleSubtitleMedium14(context),
            ),
          ],
        ),
        SizedBox(
          width: 123.w,
          height: 61.h,
          child: Image.asset(AppImages.hotLine),
        ),
      ],
    );
  }
}
