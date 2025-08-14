import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/helpers/extensions.dart';
import 'package:october_6/core/helpers/tabs_id.dart';
import 'package:october_6/core/helpers/toast_helper.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/routing/routes.dart';
import 'package:october_6/core/widgets/app_button.dart';
import 'package:october_6/features/quiz/views/manager/quiz_cubit/quiz_cubit.dart';
import 'package:october_6/features/quiz/views/widgets/quiz_questions/quiz_question_nav_button.dart';
import 'package:october_6/features/study_hall/data/models/course_content_request.dart';

class QuizQuestionsButtons extends StatelessWidget {
  const QuizQuestionsButtons({super.key});


  @override
  Widget build(BuildContext context) {
    final QuizCubit cubit = context.read<QuizCubit>();
    return Container(
      decoration: BoxDecoration(
        color: DynamicColors.backgroundCard(context),
      ),
      padding: EdgeInsets.all(16.r),
      child: Row(
        children: [
          BlocConsumer<QuizCubit, QuizState>(
            buildWhen: (previous, current) => current is! QuizTimerUpdated,
            listener: (context, state) {
              if (state is SubmitQuizSuccess) {
                cubit.studyHallCubit.getQuizzes(
                  courseContentRequest: CourseContentRequest(
                    courseId: cubit.studyHallCubit.courseId,
                    tabId: TabsId.quizTabId,
                  ),
                );
                context.pushReplacementNamed(
                  Routes.quizCompleted,
                  arguments: cubit,
                );
              } else if (state is SubmitQuizFailure) {
                ToastHelper.showErrorToast(state.errorMessage);
              }
            },
            builder: (context, state) {
              return Expanded(
                child: AppButton(
                  onTap: () {
                    cubit.submitQuiz();
                  },
                  title: 'انهاء الكويز',
                  height: 64.h,
                  isLoading: state is SubmitQuizLoading,
                ),
              );
            },
          ),
          8.horizontalSpace,
          QuizQuestionPaginationButton(
            onTap: () {
              context.read<QuizCubit>().nextPage();
            },
            icon: AppSvgs.arrowRight,
          ),
          10.horizontalSpace,
          BlocBuilder<QuizCubit, QuizState>(
            buildWhen: (previous, current) =>
                current is QuizQuestionPaginationSuccess,
            builder: (context, state) {
              final cubit = context.read<QuizCubit>();
              return Row(
                children: [
                  Text(
                    ' / ${cubit.totalPages}',
                    style: TextStyles.styleH1Bold16(
                      context,
                      color: AppColors.disabled,
                    ),
                    textDirection: TextDirection.ltr,
                  ),
                  Text(
                    '${cubit.quizQuestionCurrentPage + 1}',
                    style: TextStyles.styleH1Bold16(context),
                    textDirection: TextDirection.ltr,
                  ),
                ],
              );
            },
          ),
          10.horizontalSpace,
          BlocBuilder<QuizCubit, QuizState>(
            builder: (context, state) {
              return QuizQuestionPaginationButton(
                onTap: () {
                  context.read<QuizCubit>().previousPage();
                },
                icon: AppSvgs.arrowLeft,
                isDisabled:
                    context.read<QuizCubit>().quizQuestionCurrentPage == 0,
              );
            },
          ),
        ],
      ),
    );
  }
}
