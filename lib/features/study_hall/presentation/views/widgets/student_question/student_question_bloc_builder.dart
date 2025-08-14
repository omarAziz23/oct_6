import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/widgets/app_shimmer.dart';
import 'package:october_6/features/study_hall/data/models/tabs/student_question_model.dart';
import 'package:october_6/features/study_hall/presentation/manager/study_hall_cubit/study_hall_cubit.dart';
import 'package:october_6/features/study_hall/presentation/views/widgets/student_question/student_question_list.dart';

class StudentQuestionBlocBuilder extends StatelessWidget {
  const StudentQuestionBlocBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<StudyHallCubit, StudyHallState>(
      buildWhen: (previous, current) =>
          current is StudentQuestionSuccess ||
          current is StudentQuestionFailure ||
          current is StudentQuestionLoading,
      builder: (context, state) {
        switch (state) {
          case StudentQuestionLoading():
            return _buildLoading();
          case StudentQuestionSuccess():
            return _buildSuccess(context, state.studentQuestions);
          case StudentQuestionFailure():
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
            height: 115.h,
            borderRadius: BorderRadius.circular(8.r),
          );
        },
        separatorBuilder: (context, index) => 8.verticalSpace,
        itemCount: 16,
      ),
    );
  }

  Widget _buildSuccess(
      BuildContext context, List<StudentQuestionModel> questions) {
    return questions.isNotEmpty
        ? StudentQuestionList(
            questions: questions,
          )
        : SliverFillRemaining(
            hasScrollBody: false,
            child: Center(
              child: Text(
                'لا يوجد اسألة',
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
