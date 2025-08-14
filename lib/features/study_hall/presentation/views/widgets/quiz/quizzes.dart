import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/features/study_hall/presentation/manager/study_hall_cubit/study_hall_cubit.dart';
import 'package:october_6/features/study_hall/presentation/views/widgets/quiz/quiz_bloc_builder.dart';
import 'package:october_6/features/study_hall/presentation/views/widgets/search_and_filter/search_and_filter_field.dart';
import 'package:october_6/features/study_hall/presentation/views/widgets/tasks/task_status_badge.dart';
import 'package:sliver_tools/sliver_tools.dart';

class Quizzes extends StatelessWidget {
  const Quizzes({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<StudyHallCubit>();
    return SliverPadding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      sliver: MultiSliver(
        children: [
          16.verticalSpace,
          SearchAndFilterField(
            isQuiz: true,
            onChanged: (String search) => cubit.filterQuizzes(name: search),
            onFilterSelected: (TaskStatus status) => cubit.filterQuizzes(status: status),
          ),
          const QuizBlocBuilder(),
        ],
      ),
    );
  }
}
