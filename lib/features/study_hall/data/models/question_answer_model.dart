class QuestionAnswerModel {
  final int answerId;
  final String reply;
  final List<AnswerAttachment> answersAttachments;

  QuestionAnswerModel({
    required this.answerId,
    required this.reply,
    required this.answersAttachments,
  });

  factory QuestionAnswerModel.fromJson(Map<String, dynamic> json) {
    return QuestionAnswerModel(
      answerId: json['answerId'] as int? ?? 0,
      reply: json['reply'] as String? ?? 'لا يوجد رد',
      answersAttachments: (json['answersAttachments'] as List<dynamic>? ?? [])
          .map((item) => AnswerAttachment.fromJson(item as Map<String, dynamic>))
          .toList(),
    );
  }
}

class AnswerAttachment {
  final String pathUrl;

  AnswerAttachment({required this.pathUrl});

  factory AnswerAttachment.fromJson(Map<String, dynamic> json) {
    return AnswerAttachment(
      pathUrl: json['pathUrl'] as String? ?? 'لا يوجد رابط للمرفق',
    );
  }
}
