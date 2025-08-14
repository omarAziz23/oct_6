class AttachmentModel {
  final int attachId;
  final String attachName;
  final String? attachPathUrl;

  AttachmentModel({
    required this.attachId,
    required this.attachName,
    this.attachPathUrl,
  });

  factory AttachmentModel.fromJson(Map<String, dynamic> json) {
    return AttachmentModel(
      attachId: json['attachId'] as int? ?? 0,
      attachName: json['attachName'] as String? ?? 'لا يوجد اسم للمرفق',
      attachPathUrl: json['attachPathUrl'] as String? ?? 'لا يوجد رابط للمرفق',
    );
  }

  static List<AttachmentModel> fromJsonList(List<dynamic> jsonList) {
    return jsonList.map((e) => AttachmentModel.fromJson(e as Map<String, dynamic>)).toList();
  }
}
