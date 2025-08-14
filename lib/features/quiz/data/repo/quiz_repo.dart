import 'package:dartz/dartz.dart';
import 'package:october_6/core/networking/api_failure.dart';
import 'package:october_6/features/quiz/data/model/submit_quiz_request.dart';

abstract class QuizRepo {
  Future<Either<Failure, void>> submitQuiz({required SubmitQuizRequest submitQuizRequest});
}