import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:october_6/core/helpers/extensions.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/widgets/app_cached_network_image.dart';
import 'package:october_6/features/home/data/models/review_model.dart';
import 'package:october_6/features/home/presentation/manager/reviews/reviews_cubit.dart';

class AllReviewsListItem extends StatelessWidget {
  const AllReviewsListItem({
    super.key,
    required this.review,
  });

  final ReviewsModel review;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            context.watch<ReviewsCubit>().state is ReviewsLoading
                ? ClipRRect(
                    borderRadius: BorderRadius.circular(120.r),
                    child: SizedBox(
                      width: 47.w,
                      height: 47.h,
                      child: Image.asset(
                        AppImages.avatar,
                      ),
                    ),
                  )
                : review.clientImage == null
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
                    color: context.colorScheme.secondary,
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
            context.watch<ReviewsCubit>().state is ReviewsLoading
                ? Container()
                : Container(
                    padding: EdgeInsets.symmetric(
                      vertical: 8.h,
                      horizontal: 8.w,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10.r),
                      border: Border.all(
                        color:
                            context.colorScheme.brightness == Brightness.light
                                ? AppColors.borderLight
                                : AppColors.borderDark,
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          Icons.star,
                          color: const Color(0xFFEDBA4A),
                          size: 16.sp,
                        ),
                        4.horizontalSpace,
                        Text(
                          review.point.toString(),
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
            color: context.colorScheme.secondary,
          ),
        ),
      ],
    );
  }
}
