import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:october_6/core/networking/api_endpoints.dart';
import 'package:october_6/core/networking/api_failure.dart';
import 'package:october_6/core/networking/api_services.dart';
import 'package:october_6/features/quiz/data/model/submit_quiz_request.dart';
import 'package:october_6/features/quiz/data/repo/quiz_repo.dart';

class QuizRepoImpl implements QuizRepo{
  final ApiService apiService;

  QuizRepoImpl({required this.apiService});

  @override
  Future<Either<Failure, void>> submitQuiz({required SubmitQuizRequest submitQuizRequest}) async{
    try {
      await apiService.post(
        endpoint: ApiEndpoints.submitQuiz,
        data: submitQuizRequest.toJson(),
      );
      return const Right(null);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDioException(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

}