class QuizzesModel {
  final int quizId;
  final String quizName;
  final String? quizLocalDescription;
  final num successPercentage;
  final QuizStatus quizStatus;

  QuizzesModel({
    required this.quizId,
    required this.quizName,
    this.quizLocalDescription,
    required this.successPercentage,
    required this.quizStatus,
  });

  factory QuizzesModel.fromJson(Map<String, dynamic> json) {
    return QuizzesModel(
      quizId: json['quizeId'] as int? ?? 0,
      quizName: json['quizeName'] as String? ?? 'لا يوجد اسم للاختبار',
      quizLocalDescription: json['quizeLocalDescription'] as String? ?? 'لا يوجد وصف للاختبار',
      successPercentage: json['successPercentage'] as num? ?? 0,
      quizStatus: QuizStatus.fromJson(json['quizeStatus'] ?? {}),
    );
  }

  static List<QuizzesModel> fromJsonList(List<dynamic> jsonList) {
    return jsonList.map((json) => QuizzesModel.fromJson(json as Map<String, dynamic>)).toList();
  }
}

class QuizStatus {
  final int id;
  final String name;

  QuizStatus({
    required this.id,
    required this.name,
  });

  factory QuizStatus.fromJson(Map<String, dynamic> json) {
    return QuizStatus(
      id: json['id'] as int? ?? 0,
      name: json['name'] as String? ?? 'الحالة غير معروفة',
    );
  }
}
