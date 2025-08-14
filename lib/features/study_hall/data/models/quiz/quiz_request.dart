class QuizRequest {
  final int courseId;
  final int quizId;

  QuizRequest({
    required this.courseId,
    required this.quizId,
  });

  Map<String, dynamic> toJson() {
    return {
      'courseId': courseId,
      'quizId': quizId,
    };
  }
}
