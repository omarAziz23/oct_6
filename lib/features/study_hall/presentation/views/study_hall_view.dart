import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/core/di/service_locator.dart';
import 'package:october_6/core/helpers/tabs_id.dart';
import 'package:october_6/core/models/arguments_models/study_hall_args.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/features/study_hall/data/models/course_content_request.dart';
import 'package:october_6/features/study_hall/presentation/manager/study_hall_cubit/study_hall_cubit.dart';
import 'package:october_6/features/study_hall/presentation/views/widgets/lectures/lectures_bottom_nav_bar.dart';
import 'package:october_6/features/study_hall/presentation/views/widgets/study_hall_body.dart';

class StudyHallView extends StatelessWidget {
  const StudyHallView({super.key, required this.args});

  final StudyHallArgs args;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      // create: (context) => getIt.get<StudyHallCubit>()
      //   ..setCourseId(args.courseId)
      //   ..getLectures(
      //     courseContentRequest: CourseContentRequest(
      //       courseId: args.courseId,
      //       tabId: TabsId.lectureTabId,
      //     ),
      //   ),
      create: (context) => _createCubit(),
      child: Builder(
        builder: (context) {
          return Scaffold(
            backgroundColor: DynamicColors.backgroundCard(context),
            body: SafeArea(
              child: StudyHallBody(
                args: args,
              ),
            ),
            bottomNavigationBar: const LecturesBottomNavBar(),
          );
        },
      ),
    );
  }

  StudyHallCubit _createCubit() {
    final cubit = getIt.get<StudyHallCubit>();
    cubit.setCourseId(args.courseId);
    if (args.type == null) {
      cubit.getLectures(
        courseContentRequest: CourseContentRequest(
          courseId: args.courseId,
          tabId: TabsId.lectureTabId,
        ),
      );
    } else {
      cubit.setTab(args.type);
      switch (args.type) {
        case 0:
          cubit.getLectures(
            courseContentRequest: CourseContentRequest(
              courseId: cubit.courseId,
              tabId: TabsId.lectureTabId,
            ),
          );
        case 1:
          cubit.getMeetings(
            courseContentRequest: CourseContentRequest(
              courseId: cubit.courseId,
              tabId: TabsId.meetingTabId,
            ),
          );
        case 2:
          cubit.getAttachments(
            courseContentRequest: CourseContentRequest(
              courseId: cubit.courseId,
              tabId: TabsId.attachmentTabId,
            ),
          );
        case 3:
          cubit.tasks.clear();
          cubit.getTasks(
            courseContentRequest: CourseContentRequest(
              courseId: cubit.courseId,
              tabId: TabsId.taskTabId,
            ),
          );
        case 4:
          cubit.getStudentQuestions(
            courseContentRequest: CourseContentRequest(
              courseId: cubit.courseId,
              tabId: TabsId.questionTabId,
            ),
          );
        case 5:
          cubit.quizzes.clear();
          cubit.getQuizzes(
            courseContentRequest: CourseContentRequest(
              courseId: cubit.courseId,
              tabId: TabsId.quizTabId,
            ),
          );
      }
    }
    return cubit;
  }
}
