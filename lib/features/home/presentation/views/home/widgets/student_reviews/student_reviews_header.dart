import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/helpers/extensions.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/routing/routes.dart';

class StudentReviewsHeader extends StatelessWidget {
  const StudentReviewsHeader({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: 16.w,
        vertical: 16.h,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'آراء الطلاب',
                style: TextStyles.styleH1Bold16(
                  context,
                ),
              ),
              2.verticalSpace,
              Text(
                'آراء طلاب مراكز ٦ اكتوبر',
                style: TextStyles.styleSubtitleMedium14(
                  context,
                  color: AppColors.greenBrand,
                ),
              ),
            ],
          ),
          GestureDetector(
            onTap: () {
              context.pushNamed(Routes.allReviews);
            },
            child: Container(
              padding: EdgeInsets.symmetric(
                horizontal: 4.w,
                vertical: 4.h,
              ),
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: DynamicColors.borderDarkGrey(context),
                    width: 1.w,
                  ),
                ),
              ),
              child: Text(
                'عرض جميع الآراء',
                style: TextStyles.styleH1Bold14(context),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
