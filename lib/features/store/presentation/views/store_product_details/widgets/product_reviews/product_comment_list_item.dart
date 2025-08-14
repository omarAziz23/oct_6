import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/features/store/data/models/course_details_model.dart';

class ProductCommentListItem extends StatelessWidget {
  const ProductCommentListItem({super.key, required this.review});

  final Review review;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            SvgPicture.asset(
              AppSvgs.profile,
              width: 47.w,
              height: 47.h,
            ),
            8.horizontalSpace,
            Text(
              review.clientName,
              style: TextStyles.styleH1Bold12(
                context,
                color: DynamicColors.textParagraph(context),
              ),
            ),
            const Spacer(),
            Container(
              padding: EdgeInsets.symmetric(
                vertical: 8.h,
                horizontal: 8.w,
              ),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10.r),
                border: Border.all(
                  color: DynamicColors.border(context),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.star,
                    color: AppColors.star,
                    size: 16.sp,
                  ),
                  4.horizontalSpace,
                  Text(
                    review.rate.toString(),
                    style: TextStyles.styleH1Bold14(
                      context,
                      color: AppColors.greenBrand,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        8.verticalSpace,
        Text(
          review.review,
          style: TextStyles.styleH1Bold12(
            context,
            color: DynamicColors.textParagraph(context),
          ),
        ),
      ],
    );
  }
}
