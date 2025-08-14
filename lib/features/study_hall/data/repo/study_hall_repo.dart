import 'package:dartz/dartz.dart';
import 'package:october_6/core/networking/api_failure.dart';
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

abstract class StudyHallRepo {
  Future<Either<Failure, List<LectureModel>>> getLectures({required CourseContentRequest courseContentRequest});
  Future<Either<Failure, List<MeetingModel>>> getMeeting({required CourseContentRequest courseContentRequest});
  Future<Either<Failure, List<AttachmentModel>>> getAttachments({required CourseContentRequest courseContentRequest});
  Future<Either<Failure, List<TaskModel>>> getTasks({required CourseContentRequest courseContentRequest});
  Future<Either<Failure, List<StudentQuestionModel>>> getStudentQuestion({required CourseContentRequest courseContentRequest});
  Future<Either<Failure, List<QuizzesModel>>> getQuiz({required CourseContentRequest courseContentRequest});
  Future<Either<Failure, QuestionAnswerModel>> getQuestionAnswer({required String questionId});
  Future<Either<Failure, void>> uploadTaskAnswer({required UploadTaskAnswerRequest uploadTaskAnswerRequest});
  Future<Either<Failure, void>> addNewQuestion({required RegisterCourseQuestionRequest registerCourseQuestionRequest});
  Future<Either<Failure, QuizModel>> getCourseQuizById({required QuizRequest quizRequest});
  Future<Either<Failure, ZoomMeetingInfo>> getZoomMeetingInfo({required String meetingId});
}
