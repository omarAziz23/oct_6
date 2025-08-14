class NotificationRequest{
  final String type;
  final String code;

  NotificationRequest({required this.type, required this.code});
  
  Map<String, String> toJson() => {'type': type, 'code': code};
}