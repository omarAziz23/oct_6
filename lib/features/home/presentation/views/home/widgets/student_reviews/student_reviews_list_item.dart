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
import 'package:october_6/core/widgets/star_rating.dart';

class ReviewListItem extends StatelessWidget {
  const ReviewListItem({
    super.key,
    required this.review,
  });

  final ReviewsModel review;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 248.w,
      height: 157.h,
      padding: EdgeInsets.symmetric(
        horizontal: 16.w,
        vertical: 16.h,
      ),
      decoration: BoxDecoration(
        color: context.colorScheme.primary,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          context.watch<ReviewsCubit>().state is ReviewsLoading
              ? Row(
                  mainAxisSize: MainAxisSize.min,
                  spacing: 4.w,
                  children: List.generate(
                    5,
                    (index) => Icon(
                      Icons.star,
                      color: Colors.amber,
                      size: 14.w,
                    ),
                  ),
                )
              : StarRating(
                  rating: review.point.toDouble(),
                ),
          10.verticalSpace,
          Expanded(
            child: Text(
              review.review,
              style: TextStyles.styleH1Bold12(
                context,
                color: context.colorScheme.secondary,
              ),
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                      : ClipOval(
                          child: AppCachedNetworkImage(
                            imgUrl: review.clientImage ?? '',
                            width: 47.w,
                            height: 47.h,
                          ),
                        ),
              Text(
                review.clientName,
                style: TextStyles.styleH1Bold12(
                  context,
                  color: AppColors.disabled,
                ),
              )
            ],
          ),
        ],
      ),
    );
  }
}
