import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/features/quiz/data/model/submit_quiz_request.dart';
import 'package:october_6/features/quiz/data/repo/quiz_repo.dart';
import 'package:october_6/features/study_hall/data/models/quiz/quiz_model.dart';
import 'package:october_6/features/study_hall/presentation/manager/study_hall_cubit/study_hall_cubit.dart';


part 'quiz_state.dart';

class QuizCubit extends Cubit<QuizState> {
  QuizCubit(this.quiz, this.repo, this.studyHallCubit) : super(QuizQuestionInitial()) {
    loadPage();
  }

  final QuizModel quiz;
  final ScrollController scrollController = ScrollController();
  final QuizRepo repo;
  final StudyHallCubit studyHallCubit;

  // Pagination settings.
  int quizQuestionPageSize = 5;
  int quizQuestionCurrentPage = 0;

  int get totalPages => (quiz.quizQuestions.length + quizQuestionPageSize - 1) ~/ quizQuestionPageSize;

  // Holds the index of the selected answer for each question.
  final List<int?> selectedAnswers = [];

  /// Used to store the initial allowed time (in seconds) when starting the timer.
  late int initialAllowedTime;

  /// Selects an answer for a given question index.
  void selectAnswer({required int questionIndex, required int answerIndex}) {
    // Ensure the list is long enough.
    while (selectedAnswers.length <= questionIndex) {
      selectedAnswers.add(null); // No selection yet.
    }
    // Save the selection.
    selectedAnswers[questionIndex] = answerIndex;
    emit(QuizQuestionUpdated());
  }

  /// Loads the questions for the current page.
  void loadPage() {
    final start = quizQuestionCurrentPage * quizQuestionPageSize;
    final end = (quizQuestionCurrentPage + 1) * quizQuestionPageSize;
    final pageQuestions = quiz.quizQuestions.sublist(
      start,
      end > quiz.quizQuestions.length ? quiz.quizQuestions.length : end,
    );
    emit(
      QuizQuestionPaginationSuccess(
        currentPage: quizQuestionCurrentPage,
        startingIndex: start,
        questions: pageQuestions,
      ),
    );
  }

  /// Advances to the next page if available.
  void nextPage() {
    final nextPageStart = (quizQuestionCurrentPage + 1) * quizQuestionPageSize;
    if (nextPageStart < quiz.quizQuestions.length) {
      quizQuestionCurrentPage++;
      loadPage();
    }
  }

  /// Returns to the previous page if available.
  void previousPage() {
    if (quizQuestionCurrentPage > 0) {
      quizQuestionCurrentPage--;
      loadPage();
    }
  }

  // Timer-related variables.
  Timer? timer;
  late int quizAllowedTimerRemaining;

  /// Starts a countdown timer with the specified allowed time (in minutes).
  void startTimer({required int allowedTimeInMinutes}) {
    // Convert minutes → seconds and store as the “initial” total
    initialAllowedTime = allowedTimeInMinutes * 60;
    quizAllowedTimerRemaining = initialAllowedTime;
    timer?.cancel();
    timer = Timer.periodic(
      const Duration(seconds: 1),
      (timer) {
        if (quizAllowedTimerRemaining > 0) {
          quizAllowedTimerRemaining--;
          final minutes = (quizAllowedTimerRemaining ~/ 60).toString().padLeft(2, '0');
          final seconds = (quizAllowedTimerRemaining % 60).toString().padLeft(2, '0');
          final formattedTime = '$minutes:$seconds';
          emit(QuizTimerUpdated(formattedTime));
        } else {
          timer.cancel();
        }
      },
    );
  }

  /// Calculates the number of correct answers.
  int calculateCorrectAnswers() {
    int correctAnswers = 0;
    // Iterate over all quiz questions.
    for (int i = 0; i < quiz.quizQuestions.length; i++) {
      // Get the selected answer index for the current question.
      final int? selectedIndex = selectedAnswers.length > i ? selectedAnswers[i] : null;
      if (selectedIndex != null) {
        final QuizQuestion question = quiz.quizQuestions[i];
        // Check if the selected answer index is within range.
        if (selectedIndex < question.questionAnswers.length && question.questionAnswers[selectedIndex].isTrue) {
          correctAnswers++;
        }
      }
    }
    return correctAnswers;
  }

  /// Calculates the quiz percentage based on correct answers.
  double calculateQuizPercentage() {
    final int totalQuestions = quiz.quizQuestions.length;
    if (totalQuestions == 0) return 0.0;
    final int correct = calculateCorrectAnswers();
    return (correct / totalQuestions) * 100;
  }

  /// Calculates the answer duration (in seconds).
  ///
  /// This calculates how many seconds elapsed since the quiz started.
  /// Elapsed time in whole minutes.
  int get answerDurationInMinutes {
    final elapsedSeconds = initialAllowedTime - quizAllowedTimerRemaining;
    return elapsedSeconds ~/ 60;
  }

  /// Elapsed time in minutes, with one decimal place (e.g. "2.5 min").
  String get formattedAnswerDuration {
    final elapsedSeconds = initialAllowedTime - quizAllowedTimerRemaining;
    final elapsedMinutes = elapsedSeconds / 60.0;
    final minutesStr = elapsedMinutes.toStringAsFixed(1);
    return '$minutesStr min';
  }

  /// Submits the quiz.
  ///
  /// It calculates the answer duration before submitting.
  Future<void> submitQuiz() async {
    emit(SubmitQuizLoading());
    final submitQuizRequest = SubmitQuizRequest(
      courseQuizeId: quiz.quizId,
      correctAnswersNumber: calculateCorrectAnswers(),
      answerDuration: answerDurationInMinutes,
    );
    final result = await repo.submitQuiz(submitQuizRequest: submitQuizRequest);
    result.fold(
      (failure) {
        emit(
          SubmitQuizFailure(errorMessage: failure.errorMessage),
        );
      },
      (success) {
        emit(
          SubmitQuizSuccess(),
        );
      },
    );
  }

  @override
  Future<void> close() {
    timer?.cancel();
    scrollController.dispose();
    return super.close();
  }
}
