class StudentQuestionModel {
  final int questionId;
  final String question;
  final String clientName;
  final String clientImage;
  final String? date;
  final String? questionImage;
  final bool isAnswered;

  StudentQuestionModel({
    required this.questionId,
    required this.question,
    required this.clientName,
    required this.clientImage,
    this.date,
    this.questionImage,
    required this.isAnswered,
  });

  factory StudentQuestionModel.fromJson(Map<String, dynamic> json) {
    return StudentQuestionModel(
      questionId: json['questionId'] as int? ?? 0,
      question: json['question'] as String? ?? 'لا يوجد سؤال',
      clientName: json['clientName'] as String? ?? 'لا يوجد اسم',
      clientImage: json['clientImage'] as String? ?? 'لا توجد صورة',
      date: json['date'],
      questionImage: json['questionImage'] as String?,
      isAnswered: json['isAnswered'] as bool? ?? false,
    );
  }

  static List<StudentQuestionModel> fromJsonList(List<dynamic> jsonList) {
    return jsonList.map((json) => StudentQuestionModel.fromJson(json as Map<String, dynamic>)).toList();
  }
}
