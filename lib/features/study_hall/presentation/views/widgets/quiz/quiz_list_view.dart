import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/di/service_locator.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/features/study_hall/data/models/quiz/quiz_request.dart';
import 'package:october_6/features/study_hall/data/models/tabs/quizzes_model.dart';
import 'package:october_6/features/study_hall/presentation/manager/study_hall_cubit/study_hall_cubit.dart';
import 'package:october_6/features/study_hall/presentation/views/widgets/quiz/quiz_details_bottom_sheet.dart';
import 'package:october_6/features/study_hall/presentation/views/widgets/quiz/quiz_list_item.dart';

class QuizListView extends StatelessWidget {
  const QuizListView({
    super.key,
    required this.quizzes,
  });

  final List<QuizzesModel> quizzes;

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: EdgeInsets.symmetric(
        vertical: 16.h,
      ),
      sliver: SliverList.separated(
        itemBuilder: (context, index) {
          return InkWell(
            borderRadius: BorderRadius.circular(8.r),
            onTap: () => _showQuizDetails(
              context,
              quizzes[index],
              context.read<StudyHallCubit>(),
            ),
            child: QuizListItem(
              quiz: quizzes[index],
            ),
          );
        },
        separatorBuilder: (context, index) => 8.verticalSpace,
        itemCount: quizzes.length,
      ),
    );
  }

  void _showQuizDetails(
    BuildContext context,
    QuizzesModel quiz,
    StudyHallCubit studyHallParentCubit,
  ) {
    showModalBottomSheet(
      context: context,
      useSafeArea: true,
      isScrollControlled: true,
      elevation: 0,
      backgroundColor: DynamicColors.backgroundCard(context),
      builder: (context) {
        return BlocProvider(
          create: (context) => getIt.get<StudyHallCubit>()
            ..getQuiz(
              quizRequest: QuizRequest(
                courseId: studyHallParentCubit.courseId,
                quizId: quiz.quizId,
              ),
            ),
          child: QuizDetailsBottomSheet(
            quiz: quiz,
            studyHallParentCubit: studyHallParentCubit,
          ),
        );
      },
    );
  }
}
