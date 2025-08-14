class LectureNotificationModel {
  final int id;
  final String title;
  final String description;
  final DateTime creationDate;
  final String timeAgo;
  final DateTime? dateView;
  final int courseId;
  final int itemId;
  final int itemType;
  final bool isRead;

  LectureNotificationModel({
    required this.id,
    required this.title,
    required this.description,
    required this.creationDate,
    required this.timeAgo,
    this.dateView,
    required this.courseId,
    required this.itemId,
    required this.itemType,
    required this.isRead,
  });

  factory LectureNotificationModel.fromJson(Map<String, dynamic> json) {
    return LectureNotificationModel(
      id: json['id'] as int,
      title: json['title'] as String? ?? 'لا يوجد',
      description: json['discription'] as String? ?? 'لا يوجد',
      creationDate: DateTime.parse(json['creationDate'] as String),
      timeAgo: json['timeAgo'] as String? ?? '',
      dateView: json['dateView'] != null
          ? DateTime.parse(json['dateView'] as String)
          : null,
      courseId: json['courseId'] as int,
      itemId: json['itemId'] as int,
      itemType: json['itemType'] as int,
      isRead: json['isRead'] as bool,
    );
  }

  static List<LectureNotificationModel> fromJsonList(List<dynamic> jsonList) {
    return jsonList.map((json) => LectureNotificationModel.fromJson(json as Map<String, dynamic>)).toList();
  }
}
