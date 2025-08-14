import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/features/category_terms/data/models/coures_model.dart';
import 'package:october_6/features/category_terms/presentation/manager/category_term_cubit/category_term_cubit.dart';
import 'package:october_6/features/category_terms/presentation/views/category_term_details/widgets/reviews/category_term_student_reviews_list_item.dart';

class CategoryTermStudentReviewsList extends StatelessWidget {
  const CategoryTermStudentReviewsList({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CategoryTermCubit, CategoryTermState>(
      buildWhen: (previous, current) => current is FilterIndexUpdated,
      builder: (context, state) {
        final List<Review> reviews = context.watch<CategoryTermCubit>().filteredReviews;
        return reviews.isNotEmpty
            ? SliverPadding(
                padding: EdgeInsets.all(16.r),
                sliver: SliverList.separated(
                  itemCount: reviews.length,
                  separatorBuilder: (context, index) => Divider(
                    color: DynamicColors.borderMediumGrey(context),
                    height: 32.h,
                  ),
                  itemBuilder: (context, index) =>
                      CategoryTermStudentReviewsListItem(
                    review: reviews[index],
                  ),
                ),
              )
            : SliverFillRemaining(
                hasScrollBody: false,
                child: Center(
                  child: Text(
                    'لا يوجد تقييمات',
                    style: TextStyles.styleH1Bold16(context),
                    textAlign: TextAlign.center,
                  ),
                ),
              );
      },
    );
  }
}
