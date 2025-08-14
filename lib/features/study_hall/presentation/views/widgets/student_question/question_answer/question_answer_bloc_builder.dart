import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/widgets/app_shimmer.dart';
import 'package:october_6/features/study_hall/presentation/manager/study_hall_cubit/study_hall_cubit.dart';
import 'package:october_6/features/study_hall/presentation/views/widgets/student_question/question_answer/question_answer_content.dart';

class QuestionAnswerBlocBuilder extends StatelessWidget {
  const QuestionAnswerBlocBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<StudyHallCubit, StudyHallState>(
      buildWhen: (previous, current) => current is QuestionAnswerSuccess || current is QuestionAnswerFailure || current is QuestionAnswerLoading,
      builder: (context, state) {
        switch (state) {
          case QuestionAnswerLoading():
            return _buildLoading();
          case QuestionAnswerSuccess():
            return QuestionAnswerContent(
              questionAnswer: state.questionAnswer,
            );
          case QuestionAnswerFailure():
            return _buildFailure(context, state.errorMessage);
          default:
            return const SizedBox.shrink();
        }
      },
    );
  }

  Widget _buildLoading() {
    return Padding(
      padding: EdgeInsets.all(16.r),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 8.h,
        children: [
          AppShimmer(
            height: 6.h,
            borderRadius: BorderRadius.circular(16.r),
          ),
          AppShimmer(
            height: 6.h,
            borderRadius: BorderRadius.circular(16.r),
          ),
          AppShimmer(
            height: 6.h,
            borderRadius: BorderRadius.circular(16.r),
          ),
          AppShimmer(
            height: 6.h,
            width: 200.w,
            borderRadius: BorderRadius.circular(16.r),
          ),
          8.verticalSpace,
          AppShimmer(
            height: 205.h,
            borderRadius: BorderRadius.circular(16.r),
          ),
          AppShimmer(
            height: 205.h,
            borderRadius: BorderRadius.circular(16.r),
          ),
        ],
      ),
    );
  }

  Widget _buildFailure(BuildContext context, String errorMessage) {
    return Center(
      child: Text(
        errorMessage,
        style: TextStyles.styleH1Bold16(context),
        textAlign: TextAlign.center,
      ),
    );
  }
}
