import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:october_6/core/networking/api_endpoints.dart';
import 'package:october_6/core/networking/api_failure.dart';
import 'package:october_6/core/networking/api_services.dart';
import 'package:october_6/features/study_hall/data/models/quiz/quiz_model.dart';
import 'package:october_6/features/study_hall/data/models/quiz/quiz_request.dart';
import 'package:october_6/features/study_hall/data/models/tabs/attachment_model.dart';
import 'package:october_6/features/study_hall/data/models/course_content_request.dart';
import 'package:october_6/features/study_hall/data/models/question_answer_model.dart';
import 'package:october_6/features/study_hall/data/models/tabs/lectures_model.dart';
import 'package:october_6/features/study_hall/data/models/tabs/meeting_model.dart';
import 'package:october_6/features/study_hall/data/models/tabs/quizzes_model.dart';
import 'package:october_6/features/study_hall/data/models/regiser_course_question_request.dart';
import 'package:october_6/features/study_hall/data/models/tabs/student_question_model.dart';
import 'package:october_6/features/study_hall/data/models/tabs/task_model.dart';
import 'package:october_6/features/study_hall/data/models/upload_task_answer_request.dart';
import 'package:october_6/features/study_hall/data/models/zoom_meeting_info.dart';
import 'package:october_6/features/study_hall/data/repo/study_hall_repo.dart';

class StudyHallRepoImpl implements StudyHallRepo {
  final ApiService apiService;

  StudyHallRepoImpl({required this.apiService});

  @override
  Future<Either<Failure, List<LectureModel>>> getLectures({required CourseContentRequest courseContentRequest}) async {
    try {
      final response = await apiService.post(
        endpoint: ApiEndpoints.getCourseContent,
        data: courseContentRequest.toJson(),
      );
      final data = response['data'];
      if (data == null) {
        return const Left(
          ServerFailure(
            'data key is null',
          ),
        );
      }
      final List<LectureModel> lectures = LectureModel.fromJsonList(
        data,
      );
      return Right(lectures);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDioException(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, List<MeetingModel>>> getMeeting({required CourseContentRequest courseContentRequest}) async {
    try {
      final response = await apiService.post(
        endpoint: ApiEndpoints.getCourseContent,
        data: courseContentRequest.toJson(),
      );
      final data = response['data'];
      if (data == null) {
        return const Left(
          ServerFailure(
            'data key is null',
          ),
        );
      }
      final List<MeetingModel> meetings = MeetingModel.fromJsonList(
        data,
      );
      return Right(meetings);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDioException(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, List<AttachmentModel>>> getAttachments({required CourseContentRequest courseContentRequest}) async {
    try {
      final response = await apiService.post(
        endpoint: ApiEndpoints.getCourseContent,
        data: courseContentRequest.toJson(),
      );
      final data = response['data'];
      if (data == null) {
        return const Left(
          ServerFailure(
            'data key is null',
          ),
        );
      }
      final List<AttachmentModel> attachments = AttachmentModel.fromJsonList(
        data,
      );
      return Right(attachments);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDioException(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, List<TaskModel>>> getTasks({required CourseContentRequest courseContentRequest}) async {
    try {
      final response = await apiService.post(
        endpoint: ApiEndpoints.getCourseContent,
        data: courseContentRequest.toJson(),
      );
      final data = response['data'];
      if (data == null) {
        return const Left(
          ServerFailure(
            'data key is null',
          ),
        );
      }
      final List<TaskModel> tasks = TaskModel.fromJsonList(
        data,
      );
      return Right(tasks);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDioException(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, List<StudentQuestionModel>>> getStudentQuestion({required CourseContentRequest courseContentRequest}) async {
    try {
      final response = await apiService.post(
        endpoint: ApiEndpoints.getCourseContent,
        data: courseContentRequest.toJson(),
      );
      final data = response['data'];
      if (data == null) {
        return const Left(
          ServerFailure(
            'data key is null',
          ),
        );
      }
      final List<StudentQuestionModel> studentQuestions = StudentQuestionModel.fromJsonList(
        data,
      );
      return Right(studentQuestions);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDioException(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, List<QuizzesModel>>> getQuiz({required CourseContentRequest courseContentRequest}) async {
    try {
      final response = await apiService.post(
        endpoint: ApiEndpoints.getCourseContent,
        data: courseContentRequest.toJson(),
      );
      final data = response['data'];
      if (data == null) {
        return const Left(
          ServerFailure(
            'data key is null',
          ),
        );
      }
      final List<QuizzesModel> quizzes = QuizzesModel.fromJsonList(
        data,
      );
      return Right(quizzes);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDioException(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, void>> addNewQuestion({required RegisterCourseQuestionRequest registerCourseQuestionRequest}) async {
    try {
      final formData = await registerCourseQuestionRequest.toFormData();
      await apiService.post(
        endpoint: ApiEndpoints.registerCourseQuestion,
        data: formData,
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

  @override
  Future<Either<Failure, QuestionAnswerModel>> getQuestionAnswer({required String questionId}) async {
    try {
      final response = await apiService.get(
        endpoint: ApiEndpoints.getQuestionAnswer(questionId: questionId),
      );

      if (response['data'].isEmpty) {
        return const Left(
          ServerFailure('لا توجد اجابة'),
        );
      } else {
        final QuestionAnswerModel questionAnswer = QuestionAnswerModel.fromJson(
          response['data'][0],
        );
        return Right(questionAnswer);
      }
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDioException(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, void>> uploadTaskAnswer({required UploadTaskAnswerRequest uploadTaskAnswerRequest}) async {
    try {
      final formData = await uploadTaskAnswerRequest.toFormData();
      await apiService.post(
        endpoint: ApiEndpoints.uploadTaskAnswer,
        data: formData,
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

  @override
  Future<Either<Failure, QuizModel>> getCourseQuizById({required QuizRequest quizRequest}) async {
    try {
      final response = await apiService.post(
        endpoint: ApiEndpoints.getQuizById,
        data: quizRequest.toJson(),
      );
      final data = response['data'];
      if (data == null) {
        return const Left(
          ServerFailure(
            'data key is null',
          ),
        );
      }
      final QuizModel quiz = QuizModel.fromJson(
        data[0],
      );
      return Right(quiz);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDioException(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, ZoomMeetingInfo>> getZoomMeetingInfo({required String meetingId}) async {
    try {
      final response = await apiService.get(
        endpoint: ApiEndpoints.getZoomMeetingInfo(meetingId: meetingId),
      );
      final ZoomMeetingInfo zoomMeetingInfo = ZoomMeetingInfo.fromJson(response['data']);
      return Right(zoomMeetingInfo);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDioException(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }
}
