import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/features/home/data/models/review_model.dart';
import 'package:october_6/features/home/presentation/views/all_reviews/widgets/all_reviews_list_item.dart';

class AllReviewsList extends StatelessWidget {
  const AllReviewsList({
    super.key,
    required this.reviews,
  });

  final List<ReviewsModel> reviews;

  @override
  Widget build(BuildContext context) {
    return reviews.isNotEmpty
        ? SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            sliver: SliverList.separated(
              itemCount: reviews.length,
              separatorBuilder: (context, index) => Divider(
                color: DynamicColors.borderMediumGrey(context),
                height: 32.h,
              ),
              itemBuilder: (context, index) => AllReviewsListItem(
                review: reviews[index],
              ),
            ),
          )
        : SliverFillRemaining(
            hasScrollBody: false,
            fillOverscroll: false,
            child: Center(
              child: Text(
                'لا يوجد تقييمات',
                style: TextStyles.styleH1Bold16(context),
                textAlign: TextAlign.center,
              ),
            ),
          );
  }
}
