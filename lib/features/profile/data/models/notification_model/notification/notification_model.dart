class NotificationModel {
  final int notificationId;
  final String code;
  final String name;
  final String content;
  final String clickAction;
  final int status;
  final bool viewed;
  final int notifySenderId;
  final int type;
  final String avatar;
  final String createdAtHuman;
  final String updatedAtHuman;
  final DateTime createdAt;
  final DateTime updatedAt;

  NotificationModel({
    required this.notificationId,
    required this.code,
    required this.name,
    required this.content,
    required this.clickAction,
    required this.status,
    required this.viewed,
    required this.notifySenderId,
    required this.type,
    required this.avatar,
    required this.createdAtHuman,
    required this.updatedAtHuman,
    required this.createdAt,
    required this.updatedAt,
  });

  factory NotificationModel.fromJson(Map<String, dynamic> json) {
    return NotificationModel(
      notificationId: json['notification_id'] as int,
      code: json['code'] as String? ?? '',
      name: json['name'] as String? ?? '',
      content: json['content'] as String? ?? '',
      clickAction: json['click_action'] as String? ?? '',
      status: json['status'] as int,
      viewed: json['viewed'] == 1,
      notifySenderId: json['notify_sender_id'] as int,
      type: json['type'] as int,
      avatar: json['avatar'] as String? ?? '',
      createdAtHuman: json['created_at_human'] as String? ?? '',
      updatedAtHuman: json['updated_at_human'] as String? ?? '',
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );
  }

  static List<NotificationModel> fromJsonList(List<dynamic> list) {
    return list.map((e) => NotificationModel.fromJson(e as Map<String, dynamic>)).toList();
  }
}
