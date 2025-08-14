class SubmitQuizRequest {
  final int courseQuizeId;
  final int correctAnswersNumber;
  final int answerDuration;

  SubmitQuizRequest({
    required this.courseQuizeId,
    required this.correctAnswersNumber,
    required this.answerDuration,
  });

  Map<String, dynamic> toJson() {
    return {
      'courseQuizeId': courseQuizeId,
      'correctAnswersNumber': correctAnswersNumber,
      'answerDuration': answerDuration,
    };
  }
}
