import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/widgets/app_cached_network_image.dart';
import 'package:october_6/features/category_terms/data/models/coures_model.dart';

class CategoryTermStudentReviewsListItem extends StatelessWidget {
  const CategoryTermStudentReviewsListItem({
    super.key,
    required this.review,
  });

  final Review review;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            review.clientImage == null
                ? SvgPicture.asset(
                    AppSvgs.profile,
                    width: 47.w,
                    height: 47.h,
                  )
                : CircleAvatar(
                    child: AppCachedNetworkImage(
                      imgUrl: review.clientImage ?? '',
                      width: 47.w,
                      height: 47.h,
                    ),
                  ),
            8.horizontalSpace,
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  review.clientName,
                  style: TextStyles.styleH1Bold12(
                    context,
                    color: DynamicColors.textParagraph(context),
                  ),
                ),
                Text(
                  '3 weeks ago',
                  style: TextStyles.styleH1Bold12(
                    context,
                    color: AppColors.disabled,
                  ),
                  textDirection: TextDirection.ltr,
                ),
              ],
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
