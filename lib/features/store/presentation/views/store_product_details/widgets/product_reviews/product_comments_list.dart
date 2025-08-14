import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/features/store/presentation/manager/store_product_cubit/store_product_cubit.dart';
import 'package:october_6/features/store/data/models/course_details_model.dart';
import 'package:october_6/features/store/presentation/views/store_product_details/widgets/product_reviews/product_comment_list_item.dart';

class ProductCommentsList extends StatelessWidget {
  const ProductCommentsList({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<StoreProductCubit, StoreProductState>(
      buildWhen: (previous, current) => current is FilterIndexUpdated,
      builder: (context, state) {
        final List<Review> reviews = context.read<StoreProductCubit>().filteredStoreReviews;
        return reviews.isNotEmpty
            ? SliverList.separated(
                itemCount: 10,
                separatorBuilder: (context, index) {
                  return Divider(
                    color: DynamicColors.borderMediumGrey(context),
                    height: 32.h,
                  );
                },
                itemBuilder: (context, index) {
                  return ProductCommentListItem(
                    review: reviews[index],
                  );
                },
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
