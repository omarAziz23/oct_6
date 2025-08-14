class MessageRequest {
  final String studentCode;
  final String channelId;

  MessageRequest({required this.studentCode, required this.channelId});

  Map<String, String> toJson() => {
        'student_code': studentCode,
        'channel_id': channelId,
      };
}
