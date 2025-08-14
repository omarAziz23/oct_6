import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/features/home/data/models/review_model.dart';
import 'package:october_6/features/home/presentation/manager/reviews/reviews_cubit.dart';
import 'package:october_6/features/home/presentation/views/all_reviews/widgets/all_reviews_list.dart';
import 'package:skeletonizer/skeletonizer.dart';

class AllReviewsBlocBuilder extends StatelessWidget {
  const AllReviewsBlocBuilder({
    super.key,
  });

  static final List<ReviewsModel> _dummyReviewsList = List.generate(
    10,
    (index) => ReviewsModel(
      id: index,
      review: 'اكاديمية 6اكتوبر من احسن الناس الي عرفتهم طول فترات الدراسه شكرا جدا لحضرتكو',
      point: 5,
      clientName: 'محمود انور عبدالحسيب مهران',
    ),
  );

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ReviewsCubit, ReviewsState>(
      builder: (context, state) {
        return switch (state) {
          ReviewsLoading() => _buildLoading(),
          ReviewsSuccess() => _buildSuccess(state.reviews),
          ReviewsFailure() => _buildFailure(state.errorMessage),
          _ => _buildPlaceHolder(),
        };
      },
    );
  }

  Widget _buildLoading() {
    return Skeletonizer.sliver(
      child: AllReviewsList(
        reviews: _dummyReviewsList,
      ),
    );
  }

  Widget _buildSuccess(final List<ReviewsModel> reviews) {
    return AllReviewsList(
      reviews: reviews,
    );
  }

  Widget _buildFailure(final String errorMessage) {
    return SliverToBoxAdapter(
      child: Center(
        child: Text(
          errorMessage,
        ),
      ),
    );
  }

  Widget _buildPlaceHolder() {
    return const SliverToBoxAdapter(child: Text('Unhandled state'));
  }
}
