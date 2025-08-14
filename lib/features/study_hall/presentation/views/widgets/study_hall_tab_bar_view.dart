import 'package:flutter/material.dart';
import 'package:october_6/features/study_hall/presentation/views/widgets/attachments/attachments_bloc_builder.dart';
import 'package:october_6/features/study_hall/presentation/views/widgets/lectures/lectures_bloc_builder.dart';
import 'package:october_6/features/study_hall/presentation/views/widgets/live_lectures/live_lectures_bloc_builder.dart';
import 'package:october_6/features/study_hall/presentation/views/widgets/quiz/quizzes.dart';
import 'package:october_6/features/study_hall/presentation/views/widgets/student_question/student_question.dart';
import 'package:october_6/features/study_hall/presentation/views/widgets/tasks/tasks.dart';

class StudyHallTabBarView extends StatelessWidget {
  final int index;

  const StudyHallTabBarView({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    return switch (index) {
      // المنهج
      0 => const LecturesBlocBuilder(),
      //المحاضرات المباشرة
      1 => const LiveLecturesBlocBuilder(),
      //المرفقات
      2 => const AttachmentsBlocBuilder(),
      // المهام
      3 => const Tasks(),
      // سؤال الطالب للمدرب
      4 => const StudentQuestion(),
      // الكويزات
      5 => const Quizzes(),
      // default
      _ => const SliverToBoxAdapter(child: SizedBox.shrink()),
    };
  }
}
