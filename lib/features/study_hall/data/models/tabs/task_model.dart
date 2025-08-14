class TaskModel {
  final int taskId;
  final String taskCode;
  final String taskName;
  final DateTime creationDate;
  final String? taskLocalDescription;
  final String taskAttachment;
  final ClientTaskAttachment? clientTaskAttachment;

  TaskModel({
    required this.taskId,
    required this.taskCode,
    required this.taskName,
    required this.creationDate,
    this.taskLocalDescription,
    required this.taskAttachment,
    this.clientTaskAttachment,
  });

  factory TaskModel.fromJson(Map<String, dynamic> json) {
    return TaskModel(
      taskId: json['taskId'] as int? ?? 0,
      taskCode: json['taskCode'] as String? ?? 'لا يوجد كود للمهمة',
      taskName: json['taskName'] as String? ?? 'لا يوجد اسم للمهمة',
      creationDate: json['creationDate'] != null
          ? DateTime.tryParse(json['creationDate']) ?? DateTime.now()
          : DateTime.now(),
      taskLocalDescription: json['taskLocalDescription'] as String? ?? 'لا يوجد وصف للمهمة',
      taskAttachment: json['taskAttachment'] as String? ?? 'لا يوجد مرفق للمهمة',
      clientTaskAttachment: json['clientTaskAttachment'] != null
          ? ClientTaskAttachment.fromJson(json['clientTaskAttachment'] as Map<String, dynamic>)
          : null,
    );
  }

  static List<TaskModel> fromJsonList(List<dynamic> jsonList) {
    return jsonList.map((json) => TaskModel.fromJson(json as Map<String, dynamic>)).toList();
  }
}

class ClientTaskAttachment {
  final String answer;

  ClientTaskAttachment({required this.answer});

  factory ClientTaskAttachment.fromJson(Map<String, dynamic> json) {
    return ClientTaskAttachment(
      answer: json['answer'] as String? ?? 'لا يوجد إجابة',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'answer': answer,
    };
  }
}
