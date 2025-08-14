import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/features/home/data/models/review_model.dart';
import 'package:october_6/features/home/presentation/manager/reviews/reviews_cubit.dart';
import 'package:october_6/features/home/presentation/views/home/widgets/student_reviews/student_reviews_list.dart';
import 'package:skeletonizer/skeletonizer.dart';

class StudentReviewsBlocBuilder extends StatelessWidget {
  const StudentReviewsBlocBuilder({super.key});

  static final List<ReviewsModel> _dummyReviewsList = List.generate(
    3,
    (index) => ReviewsModel(
      id: index,
      review: 'المعهد ممتاز جداً وانا بحمد ربنا إني إلتحقت بهذا المعهد',
      point: 5,
      clientName: 'محمود انور عبدالحسيب مهران',
    ),
  );

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ReviewsCubit, ReviewsState>(
      builder: (context, state) {
        switch (state) {
          case ReviewsLoading():
            return _buildLoading();
          case ReviewsSuccess():
            return _buildSuccess(context, state.reviews);
          case ReviewsFailure():
            return _buildFailure(context, state.errorMessage);
          default:
            return const SizedBox.shrink();
        }
      },
    );
  }

  Widget _buildLoading() {
    return Skeletonizer(
      child: StudentReviewsList(
        reviews: _dummyReviewsList,
      ),
    );
  }

  Widget _buildSuccess(BuildContext context, final List<ReviewsModel> reviews) {
    return reviews.isNotEmpty
        ? StudentReviewsList(
            reviews: reviews,
          )
        : SizedBox(
            height: 157.h,
            child: Center(
              child: Text(
                'لا يوجد مراجعات',
                style: TextStyles.styleH1Bold16(context),
                textAlign: TextAlign.center,
              ),
            ),
          );
  }

  Widget _buildFailure(BuildContext context, String errorMessage) {
    return SizedBox(
      height: 157.h,
      child: Center(
        child: Text(
          errorMessage,
          style: TextStyles.styleH1Bold16(context),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
