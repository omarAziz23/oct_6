class QuizModel {
  final int quizId;
  final String quizName;
  final int quizTimeMin;
  final int questionsCount;
  final List<QuizQuestion> quizQuestions;

  QuizModel({
    required this.quizId,
    required this.quizName,
    required this.quizTimeMin,
    required this.questionsCount,
    required this.quizQuestions,
  });

  factory QuizModel.fromJson(Map<String, dynamic> json) {
    return QuizModel(
      quizId: json['quizId'] as int? ?? 0,
      quizName: json['quizName'] as String? ?? 'لا يوجد اسم للاختبار',
      quizTimeMin: json['quizTimeMin'] as int? ?? 0,
      questionsCount: json['questionsCount'] as int? ?? 0,
      quizQuestions: json['quizQuestions'] != null
          ? List<QuizQuestion>.from((json['quizQuestions'] as List)
              .map((x) => QuizQuestion.fromJson(x as Map<String, dynamic>)))
          : [],
    );
  }

  static List<QuizModel> fromJsonList(List<dynamic> jsonList) {
    return jsonList
        .map((json) => QuizModel.fromJson(json as Map<String, dynamic>))
        .toList();
  }
}

class QuizQuestion {
  final int questionId;
  final String questionName;
  final int questionSort;
  final List<QuizAnswer> questionAnswers;

  QuizQuestion({
    required this.questionId,
    required this.questionName,
    required this.questionSort,
    required this.questionAnswers,
  });

  factory QuizQuestion.fromJson(Map<String, dynamic> json) {
    return QuizQuestion(
      questionId: json['questionId'] as int? ?? 0,
      questionName: json['questionName'] as String? ?? 'لا يوجد نص للسؤال',
      questionSort: json['questionSort'] as int? ?? 0,
      questionAnswers: json['questionAnswers'] != null
          ? List<QuizAnswer>.from((json['questionAnswers'] as List)
              .map((x) => QuizAnswer.fromJson(x as Map<String, dynamic>)))
          : [],
    );
  }
}

class QuizAnswer {
  final int answerId;
  final String answerName;
  final bool isTrue;
  final int answerSort;

  QuizAnswer({
    required this.answerId,
    required this.answerName,
    required this.isTrue,
    required this.answerSort,
  });

  factory QuizAnswer.fromJson(Map<String, dynamic> json) {
    return QuizAnswer(
      answerId: json['answerId'] as int? ?? 0,
      answerName: json['answerName'] as String? ?? 'لا يوجد نص للإجابة',
      isTrue: json['istrue'] as bool? ?? false,
      answerSort: json['answerSort'] as int? ?? 0,
    );
  }
}
