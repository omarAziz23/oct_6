import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/widgets/app_shimmer.dart';
import 'package:october_6/features/study_hall/data/models/tabs/quizzes_model.dart';
import 'package:october_6/features/study_hall/presentation/manager/study_hall_cubit/study_hall_cubit.dart';
import 'package:october_6/features/study_hall/presentation/views/widgets/quiz/quiz_list_view.dart';

class QuizBlocBuilder extends StatelessWidget {
  const QuizBlocBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<StudyHallCubit, StudyHallState>(
      builder: (context, state) {
        switch (state) {
          case QuizzesLoading():
            return _buildLoading();
          case QuizzesSuccess():
            return _buildSuccess(context, state.quizzes);
          case QuizzesFailure():
            return _buildFailure(context, state.errorMessage);
          default:
            return const SizedBox.shrink();
        }
      },
    );
  }

  Widget _buildLoading() {
    return SliverPadding(
      padding: EdgeInsets.symmetric(vertical: 16.h),
      sliver: SliverList.separated(
        itemBuilder: (context, index) {
          return AppShimmer(
            height: 88.h,
            borderRadius: BorderRadius.circular(8.r),
          );
        },
        separatorBuilder: (context, index) => 8.verticalSpace,
        itemCount: 16,
      ),
    );
  }

  Widget _buildSuccess(BuildContext context, List<QuizzesModel> quizzes) {
    return quizzes.isNotEmpty
        ? QuizListView(
            quizzes: quizzes,
          )
        : SliverFillRemaining(
            hasScrollBody: false,
            child: Center(
              child: Text(
                'لا يوجد كويزات',
                style: TextStyles.styleH1Bold16(context),
                textAlign: TextAlign.center,
              ),
            ),
          );
  }

  Widget _buildFailure(BuildContext context, String errorMessage) {
    return SliverFillRemaining(
      hasScrollBody: false,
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
