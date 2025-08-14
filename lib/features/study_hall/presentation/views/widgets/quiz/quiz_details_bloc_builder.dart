import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/widgets/app_shimmer.dart';
import 'package:october_6/features/study_hall/data/models/quiz/quiz_model.dart';
import 'package:october_6/features/study_hall/data/models/tabs/quizzes_model.dart';
import 'package:october_6/features/study_hall/presentation/manager/study_hall_cubit/study_hall_cubit.dart';
import 'package:october_6/features/study_hall/presentation/views/widgets/quiz/quiz_details_row.dart';

class QuizDetailsBlocBuilder extends StatelessWidget {
  const QuizDetailsBlocBuilder({
    super.key,
    required this.quizD,
  });

  final QuizzesModel quizD;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<StudyHallCubit, StudyHallState>(
      builder: (context, state) {
        switch (state) {
          case QuizLoading():
            return _buildLoading();
          case QuizSuccess():
            return _buildSuccess(context, state.quiz);
          case QuizFailure():
            return _buildFailure(context, state.errorMessage);
          default:
            return const SizedBox.shrink();
        }
      },
    );
  }

  Widget _buildLoading() {
    return Expanded(
      child: Padding(
        padding: EdgeInsets.all(16.r),
        child: Column(
          spacing: 16.h,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            QuizDetailsRow(
              svg: AppSvgs.timer,
              title: 'مدة الكويز',
              content: '43:17 دقيقة',
              isLoading: true,
              loadingWidget: AppShimmer(
                height: 20.h,
                width: 70.w,
                borderRadius: BorderRadius.circular(16.r),
              ),
            ),
            QuizDetailsRow(
              svg: AppSvgs.taskSquare,
              title: 'عدد الإجابات الصحيحة',
              content: '3 / 20',
              isLoading: true,
              loadingWidget: AppShimmer(
                height: 20.h,
                width: 45.w,
                borderRadius: BorderRadius.circular(16.r),
              ),
            ),
            QuizDetailsRow(
              svg: AppSvgs.chart,
              title: 'نتيجة الكويز',
              content: '20 %',
              isLoading: true,
              loadingWidget: AppShimmer(
                height: 20.h,
                width: 35.w,
                borderRadius: BorderRadius.circular(16.r),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSuccess(BuildContext context, QuizModel quiz) {
    final bool quizNew = quizD.quizStatus.name == 'New';
    return Expanded(
      child: Padding(
        padding: EdgeInsets.all(16.r),
        child: Column(
          spacing: 16.h,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            QuizDetailsRow(
              svg: AppSvgs.timer,
              title: 'مدة الكويز',
              content: '${quiz.quizTimeMin} دقيقة',
            ),
            QuizDetailsRow(
              svg: AppSvgs.taskSquare,
              title: 'عدد الإجابات الصحيحة',
              content: '${quiz.quizQuestions.length} / ${quizNew ? '-' : '0'}',
            ),
            QuizDetailsRow(
              svg: AppSvgs.chart,
              title: 'نتيجة الكويز',
              content: '% ${quizNew ? '-' : quizD.successPercentage}',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFailure(BuildContext context, String errorMessage) {
    return Expanded(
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
