class ChatMessagesModel {
  final int messageId;
  final int messageGroupId;
  final String text;
  final String file;
  //final int fileId;
  final int parentId;
  final String reply;
  final int fromId;
  final int toId;
  final String fromType;
  final String toType;
  final int isRead;
  final int isDelivered;
  final String createdAt;
  final String updatedAt;
  final String pictureFrom;
  final String pictureTo;

  ChatMessagesModel({
    required this.messageId,
    required this.messageGroupId,
    required this.text,
    required this.file,
    //required this.fileId,
    required this.parentId,
    required this.reply,
    required this.fromId,
    required this.toId,
    required this.fromType,
    required this.toType,
    required this.isRead,
    required this.isDelivered,
    required this.createdAt,
    required this.updatedAt,
    required this.pictureFrom,
    required this.pictureTo,
  });

  factory ChatMessagesModel.fromJson(Map<String, dynamic> json) {
    return ChatMessagesModel(
      messageId: json['message_id'],
      messageGroupId: json['message_group_id'],
      text: json['text'],
      file: json['file'],
      //fileId: json['file_id'],
      parentId: json['parent_id'],
      reply: json['reply'],
      fromId: json['from_id'],
      toId: json['to_id'],
      fromType: json['from_type'],
      toType: json['to_type'],
      isRead: json['is_read'],
      isDelivered: json['is_delivered'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      pictureFrom: json['picture_from'],
      pictureTo: json['picture_to'],
    );
  }

  static List<ChatMessagesModel> fromJsonList(List<dynamic> jsonList) {
    return jsonList.map((json) => ChatMessagesModel.fromJson(json)).toList();
  }
}
