import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/features/store/presentation/views/store_product_details/widgets/product_reviews/add_product_comment.dart';
import 'package:october_6/features/store/presentation/views/store_product_details/widgets/product_reviews/product_comments_list.dart';
import 'package:october_6/features/store/presentation/views/store_product_details/widgets/product_reviews/product_reviews_filter.dart';
import 'package:sliver_tools/sliver_tools.dart';

class ProductReviews extends StatelessWidget {
  const ProductReviews({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiSliver(
      children: [
        const ProductReviewsFilter(),
        16.verticalSpace,
        const AddProductCommentButton(),
        16.verticalSpace,
        const ProductCommentsList(),
      ],
    );
  }
}
