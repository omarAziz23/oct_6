part of 'quiz_cubit.dart';

@immutable
sealed class QuizState {}

final class QuizQuestionInitial extends QuizState {}

final class QuizQuestionUpdated extends QuizState {}

class QuizQuestionPaginationSuccess extends QuizState {
  final int currentPage;
  final int startingIndex; // Global starting index (0-based)
  final List<QuizQuestion> questions;

  QuizQuestionPaginationSuccess({
    required this.currentPage,
    required this.startingIndex,
    required this.questions,
  });
}

class QuizTimerUpdated extends QuizState {
  final String formattedTime;

  QuizTimerUpdated(this.formattedTime);
}

final class SubmitQuizLoading extends QuizState {}

final class SubmitQuizSuccess extends QuizState {}

final class SubmitQuizFailure extends QuizState {
  final String errorMessage;

  SubmitQuizFailure({required this.errorMessage});
}
