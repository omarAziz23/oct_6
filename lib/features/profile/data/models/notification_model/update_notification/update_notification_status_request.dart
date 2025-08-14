class UpdateNotificationStatusRequest {
  final int notificationId;
  final int code;

  UpdateNotificationStatusRequest({
    required this.notificationId,
    required this.code,
  });

  Map<String, Object> toJson() => {
        'notification_id': notificationId,
        'code': code,
      };
}
