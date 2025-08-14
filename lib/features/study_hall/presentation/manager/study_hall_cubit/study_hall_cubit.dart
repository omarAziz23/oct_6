import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/core/helpers/file_downloader.dart';
import 'package:october_6/features/study_hall/data/models/course_content_request.dart';
import 'package:october_6/features/study_hall/data/models/question_answer_model.dart';
import 'package:october_6/features/study_hall/data/models/quiz/quiz_model.dart';
import 'package:october_6/features/study_hall/data/models/quiz/quiz_request.dart';
import 'package:october_6/features/study_hall/data/models/regiser_course_question_request.dart';
import 'package:october_6/features/study_hall/data/models/tabs/attachment_model.dart';
import 'package:october_6/features/study_hall/data/models/tabs/lectures_model.dart';
import 'package:october_6/features/study_hall/data/models/tabs/meeting_model.dart';
import 'package:october_6/features/study_hall/data/models/tabs/quizzes_model.dart';
import 'package:october_6/features/study_hall/data/models/tabs/student_question_model.dart';
import 'package:october_6/features/study_hall/data/models/tabs/task_model.dart';
import 'package:october_6/features/study_hall/data/models/upload_task_answer_request.dart';
import 'package:october_6/features/study_hall/data/models/zoom_meeting_info.dart';
import 'package:october_6/features/study_hall/data/repo/study_hall_repo.dart';
import 'package:october_6/features/study_hall/presentation/views/widgets/tasks/task_status_badge.dart';

part 'study_hall_state.dart';

class StudyHallCubit extends Cubit<StudyHallState> {
  StudyHallCubit(this.repo) : super(StudyHallInitial());
  final StudyHallRepo repo;
  int selectedStudyHallTab = 0;
  int lectureStepActiveIndex = 0;
  List<LectureModel> lectures = [];
  List<TaskModel> tasks = [];
  List<QuizzesModel> quizzes = [];
  File? selectedFile;
  late int courseId;
  final TextEditingController questionController = TextEditingController();
  final GlobalKey<FormState> questionFormKey = GlobalKey<FormState>();
  late final QuizModel quiz;
  bool isPdf = true;

  @override
  Future<void> close() {
    questionController.dispose();
    return super.close();
  }

  void incrementLectureStepActiveIndex() {
    if (lectureStepActiveIndex < lectures.length - 1) {
      lectureStepActiveIndex++;
      emit(LectureStepUpdated());
    }
  }

  void decrementLectureStepActiveIndex() {
    if (lectureStepActiveIndex > 0) {
      lectureStepActiveIndex--;
      emit(LectureStepUpdated());
    }
  }

  double get lectureStepPercentage {
    if (lectures.isEmpty) return 0.0;
    return (lectureStepActiveIndex + 1) / lectures.length;
  }

  void switchLectureMedia() {
    isPdf = !isPdf;
    emit(LectureMediaSwitched());
  }

  void setCourseId(int courseId) {
    this.courseId = courseId;
  }

  void setTab(int? type) {
    selectedStudyHallTab = type ?? 0;
  }

  void changeQuestionTab(int index) {
    selectedStudyHallTab = index;
    emit(StudyHallTabUpdated());
  }

  void pickFile(File file) {
    selectedFile = file;
    emit(FilePicked());
  }

  // Tabs Methods
  Future<void> getLectures({required CourseContentRequest courseContentRequest}) async {
    emit(LecturesLoading());
    final result = await repo.getLectures(courseContentRequest: courseContentRequest);
    result.fold(
      (failure) {
        emit(LecturesFailure(errorMessage: failure.errorMessage));
      },
      (lectures) {
        this.lectures.clear();
        this.lectures.addAll(lectures);
        emit(LecturesSuccess(lectures: lectures));
      },
    );
  }

  Future<void> getMeetings({required CourseContentRequest courseContentRequest}) async {
    emit(MeetingsLoading());
    final result = await repo.getMeeting(courseContentRequest: courseContentRequest);
    result.fold(
      (failure) {
        emit(MeetingsFailure(errorMessage: failure.errorMessage));
      },
      (meetings) {
        emit(MeetingsSuccess(meetings: meetings));
      },
    );
  }

  Future<void> getAttachments({required CourseContentRequest courseContentRequest}) async {
    emit(AttachmentsLoading());
    final result = await repo.getAttachments(courseContentRequest: courseContentRequest);
    result.fold(
      (failure) {
        emit(AttachmentsFailure(errorMessage: failure.errorMessage));
      },
      (attachments) {
        emit(AttachmentsSuccess(attachments: attachments));
      },
    );
  }

  Future<void> getTasks({required CourseContentRequest courseContentRequest}) async {
    emit(TasksLoading());
    final result = await repo.getTasks(courseContentRequest: courseContentRequest);
    result.fold(
      (failure) {
        emit(TasksFailure(errorMessage: failure.errorMessage));
      },
      (tasks) {
        this.tasks.addAll(tasks);
        emit(TasksSuccess(tasks: tasks));
      },
    );
  }

  Future<void> getStudentQuestions({required CourseContentRequest courseContentRequest}) async {
    emit(StudentQuestionLoading());
    final result = await repo.getStudentQuestion(courseContentRequest: courseContentRequest);
    result.fold(
      (failure) {
        emit(StudentQuestionFailure(errorMessage: failure.errorMessage));
      },
      (studentQuestions) {
        emit(StudentQuestionSuccess(studentQuestions: studentQuestions));
      },
    );
  }

  Future<void> getQuizzes({required CourseContentRequest courseContentRequest}) async {
    emit(QuizzesLoading());
    final result = await repo.getQuiz(courseContentRequest: courseContentRequest);
    result.fold(
      (failure) {
        emit(QuizzesFailure(errorMessage: failure.errorMessage));
      },
      (quizzes) {
        this.quizzes.addAll(quizzes);
        emit(
          QuizzesSuccess(quizzes: quizzes),
        );
      },
    );
  }

  Future<void> uploadTaskAnswer({required UploadTaskAnswerRequest uploadTaskAnswerRequest}) async {
    emit(UploadTaskAnswerLoading());
    final result = await repo.uploadTaskAnswer(uploadTaskAnswerRequest: uploadTaskAnswerRequest);
    result.fold(
      (failure) {
        emit(UploadTaskAnswerFailure(errorMessage: failure.errorMessage));
      },
      (success) {
        emit(UploadTaskAnswerSuccess());
      },
    );
  }

  Future<void> addNewQuestion({required RegisterCourseQuestionRequest registerCourseQuestionRequest}) async {
    emit(AddNewQuestionLoading());
    final result = await repo.addNewQuestion(
      registerCourseQuestionRequest: registerCourseQuestionRequest,
    );
    result.fold(
      (failure) {
        emit(AddNewQuestionFailure(errorMessage: failure.errorMessage));
      },
      (success) {
        emit(AddNewQuestionSuccess());
      },
    );
  }

  Future<void> getQuestionAnswer({required String questionId}) async {
    emit(QuestionAnswerLoading());
    final result = await repo.getQuestionAnswer(questionId: questionId);
    result.fold(
      (failure) {
        emit(QuestionAnswerFailure(errorMessage: failure.errorMessage));
      },
      (questionAnswer) {
        emit(QuestionAnswerSuccess(questionAnswer: questionAnswer));
      },
    );
  }

  Future<void> getQuiz({required QuizRequest quizRequest}) async {
    emit(QuizLoading());
    final result = await repo.getCourseQuizById(quizRequest: quizRequest);
    result.fold(
      (failure) {
        emit(QuizFailure(errorMessage: failure.errorMessage));
      },
      (quiz) {
        this.quiz = quiz;
        emit(QuizSuccess(quiz: quiz));
      },
    );
  }

  /// Returns filtered tasks based on the provided [name] and/or [status].
  List<TaskModel> _filterTasks({String? name, TaskStatus? status}) {
    return tasks.where((task) {
      // By default, the task matches if there is no name filter.
      bool matchesName = name == null || name.trim().isEmpty ? true : task.taskName.toLowerCase().contains(name.toLowerCase());
      // Status filtering
      bool matchesStatus = true;
      if (status != null) {
        switch (status) {
          case TaskStatus.pending:
            matchesStatus = task.clientTaskAttachment == null;
            break;
          case TaskStatus.answerSent:
            matchesStatus = task.clientTaskAttachment != null;
            break;
          default:
            matchesStatus = true;
        }
      }
      return matchesName && matchesStatus;
    }).toList();
  }

  /// Returns filtered quizzes based on the provided [name] and/or [status].
  List<QuizzesModel> _filterQuizzes({String? name, TaskStatus? status}) {
    return quizzes.where((quiz) {
      bool matchesName = name == null || name.trim().isEmpty ? true : quiz.quizName.toLowerCase().contains(name.toLowerCase());
      bool matchesStatus = true;
      if (status != null) {
        switch (status) {
          case TaskStatus.newTask:
            matchesStatus = quiz.quizStatus.name == 'New';
            break;
          case TaskStatus.passed:
            matchesStatus = quiz.quizStatus.name == 'Passed';
            break;
          case TaskStatus.notPassed:
            matchesStatus = quiz.quizStatus.name == 'NotPassed';
            break;
          default:
            matchesStatus = true;
        }
      }
      return matchesName && matchesStatus;
    }).toList();
  }

  /// Call this method to filter tasks based on [name] and/or [status].
  void filterTasks({String? name, TaskStatus? status}) {
    final filteredTasks = _filterTasks(name: name, status: status);
    emit(TasksSuccess(tasks: filteredTasks));
  }

  /// Call this method to filter quizzes based on [name] and/or [status].
  void filterQuizzes({String? name, TaskStatus? status}) {
    final filteredQuizzes = _filterQuizzes(name: name, status: status);
    emit(QuizzesSuccess(quizzes: filteredQuizzes));
  }

  /// Resets the tasks filter by emitting the original task list.
  void removeTaskFilters() {
    emit(TasksSuccess(tasks: tasks));
  }

  /// Resets the quizzes filter by emitting the original quiz list.
  void removeQuizFilters() {
    emit(QuizzesSuccess(quizzes: quizzes));
  }

  /// holds current progress for each index (0.0–1.0)
  final Map<int, double> downloadProgress = {};

  /// maps index → local file path after a successful download
  final Map<int, String> downloadedFilePaths = {};

  /// Downloads the attachment at [index]
  Future<void> downloadAttachment({required int index, required String fileName, required String url}) async {
    try {
      downloadProgress[index] = 0.0;
      emit(AttachmentDownloadInProgress(index: index, progress: 0.0));

      final String savedPath = await FileDownloader.downloadFile(
        url: url,
        fileName: fileName,
        onProgress: (received, total) {
          if (total > 0) {
            final p = received / total;
            downloadProgress[index] = p;
            emit(AttachmentDownloadInProgress(index: index, progress: p));
          }
        },
      );

      downloadProgress.remove(index);
      downloadedFilePaths[index] = savedPath;
      emit(AttachmentDownloadSuccess(index: index, filePath: savedPath));
    } catch (e) {
      downloadProgress.remove(index);
      emit(AttachmentDownloadFailure(index: index, errorMessage: e.toString()));
    }
  }

  /// Downloads all attachments
  Future<void> downloadAllAttachments(List<AttachmentModel> attachments) async {
    for (int i = 0; i < attachments.length; i++) {
      final attachment = attachments[i];
      if (attachment.attachPathUrl != null && downloadedFilePaths[i] == null) {
        await downloadAttachment(
          index: i,
          url: attachment.attachPathUrl!,
          fileName: attachment.attachName,
        );
      }
    }
  }

  // Holds current progress for each file (by URL or fileName)
  final Map<String, double> fileDownloadProgress = {};

  // Maps file URL → local file path after a successful download
  final Map<String, String> downloadedFiles = {};

  void resetDownloads() {
    fileDownloadProgress.clear();
    downloadedFiles.clear();
  }

  /// Downloads a single file
  Future<void> downloadFile({required String fileName, required String url}) async {
    try {
      fileDownloadProgress[url] = 0.0;
      emit(FileDownloadInProgress(url: url, progress: 0.0));

      final String savedPath = await FileDownloader.downloadFile(
        url: url,
        fileName: fileName,
        onProgress: (received, total) {
          if (total > 0) {
            final progress = received / total;
            fileDownloadProgress[url] = progress;
            emit(FileDownloadInProgress(url: url, progress: progress));
          }
        },
      );

      fileDownloadProgress.remove(url);
      downloadedFiles[url] = savedPath;
      emit(FileDownloadSuccess(url: url, filePath: savedPath));
    } catch (e) {
      fileDownloadProgress.remove(url);
      emit(FileDownloadFailure(url: url, errorMessage: e.toString()));
    }
  }

  Future<void> getZoomMeetingInfo({required String meetingId}) async {
    emit(ZoomMeetingInfoLoading());
    final result = await repo.getZoomMeetingInfo(meetingId: meetingId);
    result.fold(
      (failure) {
        emit(ZoomMeetingInfoFailure(errorMessage: failure.errorMessage));
      },
      (zoomMeeting) {
        emit(ZoomMeetingInfoSuccess(zoomMeetingInfo: zoomMeeting));
      },
    );
  }
}
