part of 'study_hall_cubit.dart';

@immutable
sealed class StudyHallState {}

final class StudyHallInitial extends StudyHallState {}

final class StudyHallTabUpdated extends StudyHallState {}

final class LectureStepUpdated extends StudyHallState {}

final class LectureMediaSwitched extends StudyHallState {}

final class LecturesLoading extends StudyHallState {}

final class LecturesSuccess extends StudyHallState {
  final List<LectureModel> lectures;

  LecturesSuccess({required this.lectures});
}

final class LecturesFailure extends StudyHallState {
  final String errorMessage;

  LecturesFailure({required this.errorMessage});
}

final class MeetingsLoading extends StudyHallState {}

final class MeetingsSuccess extends StudyHallState {
  final List<MeetingModel> meetings;

  MeetingsSuccess({required this.meetings});
}

final class MeetingsFailure extends StudyHallState {
  final String errorMessage;

  MeetingsFailure({required this.errorMessage});
}

final class AttachmentsLoading extends StudyHallState {}

final class AttachmentsSuccess extends StudyHallState {
  final List<AttachmentModel> attachments;

  AttachmentsSuccess({required this.attachments});
}

final class AttachmentsFailure extends StudyHallState {
  final String errorMessage;

  AttachmentsFailure({required this.errorMessage});
}

final class TasksLoading extends StudyHallState {}

final class TasksSuccess extends StudyHallState {
  final List<TaskModel> tasks;

  TasksSuccess({required this.tasks});
}

final class TasksFailure extends StudyHallState {
  final String errorMessage;

  TasksFailure({required this.errorMessage});
}

final class UploadTaskAnswerLoading extends StudyHallState {}

final class UploadTaskAnswerSuccess extends StudyHallState {}

final class UploadTaskAnswerFailure extends StudyHallState {
  final String errorMessage;

  UploadTaskAnswerFailure({required this.errorMessage});
}

final class StudentQuestionLoading extends StudyHallState {}

final class StudentQuestionSuccess extends StudyHallState {
  final List<StudentQuestionModel> studentQuestions;

  StudentQuestionSuccess({required this.studentQuestions});
}

final class StudentQuestionFailure extends StudyHallState {
  final String errorMessage;

  StudentQuestionFailure({required this.errorMessage});
}

final class AddNewQuestionLoading extends StudyHallState {}

final class AddNewQuestionSuccess extends StudyHallState {}

final class AddNewQuestionFailure extends StudyHallState {
  final String errorMessage;

  AddNewQuestionFailure({required this.errorMessage});
}

final class QuizzesLoading extends StudyHallState {}

final class QuizzesSuccess extends StudyHallState {
  final List<QuizzesModel> quizzes;

  QuizzesSuccess({required this.quizzes});
}

final class QuizzesFailure extends StudyHallState {
  final String errorMessage;

  QuizzesFailure({required this.errorMessage});
}

final class QuestionAnswerLoading extends StudyHallState {}

final class QuestionAnswerSuccess extends StudyHallState {
  final QuestionAnswerModel questionAnswer;

  QuestionAnswerSuccess({required this.questionAnswer});
}

final class QuestionAnswerFailure extends StudyHallState {
  final String errorMessage;

  QuestionAnswerFailure({required this.errorMessage});
}

final class FilePicked extends StudyHallState {}

final class QuizLoading extends StudyHallState {}

final class QuizSuccess extends StudyHallState {
  final QuizModel quiz;

  QuizSuccess({required this.quiz});
}

final class QuizFailure extends StudyHallState {
  final String errorMessage;

  QuizFailure({required this.errorMessage});
}

final class AttachmentDownloadInProgress extends StudyHallState {
  final int index;
  final double progress;

  AttachmentDownloadInProgress({
    required this.index,
    required this.progress,
  });
}

final class AttachmentDownloadSuccess extends StudyHallState {
  final int index;
  final String filePath;

  AttachmentDownloadSuccess({
    required this.index,
    required this.filePath,
  });
}

final class AttachmentDownloadFailure extends StudyHallState {
  final int index;
  final String errorMessage;

  AttachmentDownloadFailure({
    required this.index,
    required this.errorMessage,
  });
}

class FileDownloadInProgress extends StudyHallState {
  final String url;
  final double progress;

  FileDownloadInProgress({
    required this.url,
    required this.progress,
  });
}

class FileDownloadSuccess extends StudyHallState {
  final String url;
  final String filePath;

  FileDownloadSuccess({
    required this.url,
    required this.filePath,
  });
}

class FileDownloadFailure extends StudyHallState {
  final String url;
  final String errorMessage;

  FileDownloadFailure({
    required this.url,
    required this.errorMessage,
  });
}

final class ZoomMeetingInfoLoading extends StudyHallState {}

final class ZoomMeetingInfoSuccess extends StudyHallState {
  final ZoomMeetingInfo zoomMeetingInfo;

  ZoomMeetingInfoSuccess({required this.zoomMeetingInfo});
}

final class ZoomMeetingInfoFailure extends StudyHallState {
  final String errorMessage;

  ZoomMeetingInfoFailure({required this.errorMessage});
}
