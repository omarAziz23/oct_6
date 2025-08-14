import 'package:october_6/features/study_hall/data/models/quiz/quiz_model.dart';
import 'package:october_6/features/study_hall/presentation/manager/study_hall_cubit/study_hall_cubit.dart';

class QuizArgsModel {
  final QuizModel quiz;
  final StudyHallCubit studyHallCubit;

  QuizArgsModel({required this.quiz, required this.studyHallCubit});
}