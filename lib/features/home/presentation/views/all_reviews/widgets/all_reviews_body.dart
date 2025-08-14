import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/widgets/app_academy_contacts/app_academy_contacts.dart';
import 'package:october_6/features/home/presentation/views/all_reviews/widgets/all_reviews_bloc_builder.dart';
import 'package:october_6/features/home/presentation/views/all_reviews/widgets/reviews_filter.dart';

class AllReviewsBody extends StatelessWidget {
  const AllReviewsBody({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        const SliverToBoxAdapter(
          child: ReviewsFilter(),
        ),
        const AllReviewsBlocBuilder(),
        SliverToBoxAdapter(
          child: 16.verticalSpace,
        ),
        // ensure that the footer always stay at bottom
        const SliverFillRemaining(
          hasScrollBody: false,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              AppAcademyContacts(),
            ],
          ),
        ),
      ],
    );
  }
}

